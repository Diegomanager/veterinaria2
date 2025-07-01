# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Limpiar las tablas
# Limpiar las tablas
Animal.destroy_all
Owner.destroy_all
Species.destroy_all

# Crear especies
pokemon = Species.create(name: 'Pokemon')
digimon = Species.create(name: 'Digimon')

# Crear propietarios
Owner.create(full_name: 'Sam Smith', age: 34)
Owner.create(full_name: 'Jeniffer Orwell', age: 34)
Owner.create(full_name: 'Bob', age: 45)
Owner.create(full_name: 'Melody Pond', age: 77)
Owner.create(full_name: 'Dean Winchester', age: 14)
Owner.create(full_name: 'Jodie Whittaker', age: 38)

owners = {
    'Sam Smith' => Owner.find_by(full_name: 'Sam Smith'),
    'Jeniffer Orwell' => Owner.find_by(full_name: 'Jeniffer Orwell'),
    'Bob' => Owner.find_by(full_name: 'Bob'),
    'Melody Pond' => Owner.find_by(full_name: 'Melody Pond'),
    'Dean Winchester' => Owner.find_by(full_name: 'Dean Winchester'),
    'Jodie Whittaker' => Owner.find_by(full_name: 'Jodie Whittaker')
}

# Función para determinar la especie
def determine_species(name, pokemon, digimon)
    if name.end_with?('mon')
        digimon
    else
        pokemon
    end
end

# Datos de los animales
animals_data = [
    { name: 'Agumon', date_of_birth: Date.new(2020, 2, 3), weight_kg: 10.23, neutered: true, escape_attempts: 0, owner_id: owners['Sam Smith'].id },
    { name: 'Gabumon', date_of_birth: Date.new(2018, 11, 15), weight_kg: 8, neutered: true, escape_attempts: 2, owner_id: owners['Jeniffer Orwell'].id },
    { name: 'Pikachu', date_of_birth: Date.new(2021, 1, 7), weight_kg: 15.04, neutered: false, escape_attempts: 1, owner_id: owners['Jeniffer Orwell'].id },
    { name: 'Devimon', date_of_birth: Date.new(2017, 5, 12), weight_kg: 11, neutered: true, escape_attempts: 5, owner_id: owners['Bob'].id },
    { name: 'Charmander', date_of_birth: Date.new(2020, 2, 8), weight_kg: 11, neutered: false, escape_attempts: 0, owner_id: owners['Melody Pond'].id },
    { name: 'Plantmon', date_of_birth: Date.new(2021, 11, 15), weight_kg: 5.7, neutered: true, escape_attempts: 2, owner_id: owners['Bob'].id },
    { name: 'Squirtle', date_of_birth: Date.new(1993, 4, 2), weight_kg: 12.13, neutered: false, escape_attempts: 3, owner_id: owners['Melody Pond'].id },
    { name: 'Angemon', date_of_birth: Date.new(2005, 6, 12), weight_kg: 45, neutered: true, escape_attempts: 1, owner_id: owners['Dean Winchester'].id },
    { name: 'Boarmon', date_of_birth: Date.new(2005, 6, 7), weight_kg: 20.4, neutered: true, escape_attempts: 7, owner_id: owners['Dean Winchester'].id },
    { name: 'Blossom', date_of_birth: Date.new(1998, 10, 13), weight_kg: 17, neutered: true, escape_attempts: 3, owner_id: owners['Melody Pond'].id }
]

# Crear los animales
animals_data.each do |animal_data|
    species = determine_species(animal_data[:name], pokemon, digimon)
    Animal.create(animal_data.merge(species: species))
end

puts "Created #{Animal.count} animals."