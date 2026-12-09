import { supabase } from './supabaseClient'

async function testConnection() {
	const { data, error } = await supabase
		.from('students')
		.select('*')
		.limit(5)

	if (error) {
		console.error('Connection failed:', error.message)
		return
	}

	console.log('SUCCESS! Supabase connected.')
	console.log('Student records:', data)
}

testConnection()