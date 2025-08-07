require 'optparse'

def generar_contraseña(longitud, incluir_mayusculas, incluir_minusculas, incluir_numeros, incluir_simbolos)
  caracteres = []
  caracteres += ('A'..'Z').to_a if incluir_mayusculas
  caracteres += ('a'..'z').to_a if incluir_minusculas
  caracteres += ('0'..'9').to_a if incluir_numeros
  caracteres += %w(! @ # $ % ^ & * ( ) - _ = + [ ] { } | ; : , . < > / ?) if incluir_simbolos

  return "Por favor, elija al menos un tipo de caracter." if caracteres.empty?

  contraseña = ""
  longitud.times do
    contraseña << caracteres.sample
  end

  contraseña
end

options = {
  mayusculas: false,
  minusculas: false,
  numeros: false,
  simbolos: false
}

OptionParser.new do |opts|
  opts.banner = "Uso: ruby contraseñas.rb [longitud] [opciones]"

  opts.on("-M", "--[no-]mayusculas", "Incluir letras mayúsculas") do |v|
    options[:mayusculas] = v
  end

  opts.on("-m", "--[no-]minusculas", "Incluir letras minúsculas") do |v|
    options[:minusculas] = v
  end

  opts.on("-n", "--[no-]numeros", "Incluir números") do |v|
    options[:numeros] = v
  end

  opts.on("-s", "--[no-]simbolos", "Incluir símbolos") do |v|
    options[:simbolos] = v
  end

  opts.on("-h", "--help", "Muestra este mensaje de ayuda") do
    puts opts
    exit
  end
end.parse!

longitud = ARGV.first.to_i
longitud = 12 if longitud <= 0 # Valor por defecto si no se especifica o es inválido

# Si no se especifica ninguna opción, incluirlas todas por defecto
if !options[:mayusculas] && !options[:minusculas] && !options[:numeros] && !options[:simbolos]
  options[:mayusculas] = true
  options[:minusculas] = true
  options[:numeros] = true
  options[:simbolos] = true
end

nueva_contraseña = generar_contraseña(longitud, options[:mayusculas], options[:minusculas], options[:numeros], options[:simbolos])
puts "Su nueva contraseña es: #{nueva_contraseña}"