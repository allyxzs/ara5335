# Command-line demo for ARA 5335 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5335"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5335.summary(lang)
puts Ara5335.privacy_note(lang)
puts
puts "== Ideas =="
Ara5335::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5335.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5335.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5335.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5335::Task.new("venue", true), Ara5335::Task.new("cake")]
guests = [Ara5335::Guest.new("Ana", 1, true), Ara5335::Guest.new("Bob", 1)]
moments = [Ara5335::Moment.new("19:00", "arrival"), Ara5335::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5335.tasks_done(tasks)}/#{tasks.size} (#{Ara5335.progress(Ara5335.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5335.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5335.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5335.budget_share(195.5, guests.size)}"
puts Ara5335.retrospective(moments, lang)
puts Ara5335.welcome("Allyson", lang)
