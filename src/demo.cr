# Command-line demo for ARA 6112 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6112"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6112.summary(lang)
puts Ara6112::FUNC[lang]
puts Ara6112.privacy_note(lang)
puts
puts "== Ideas =="
Ara6112::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6112.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6112.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6112.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6112.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6112.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6112.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6112.collection_progress(18, 24)}%"
tasks = [Ara6112::Task.new("bookings", true), Ara6112::Task.new("pack")]
records = [Ara6112::Record.new("beach kit", 1, true), Ara6112::Record.new("documents", 1)]
moments = [Ara6112::Moment.new("09:00", "start"), Ara6112::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6112.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6112.checked_count(records)}/#{records.size}"
puts Ara6112.retrospective(moments, lang)
