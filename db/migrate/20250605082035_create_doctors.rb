class CreateDoctors < ActiveRecord::Migration[8.0]
  def change
    create_table :doctors do |t|
      t.timestamps
      t.string :first_name
      t.string :last_name
      t.string :specialty
      t.string :zip_code
      has_many :appointments
      has_many :patients, through: :appointments
    end
  end
end
