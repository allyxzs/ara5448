# Command-line demo for ARA 5448 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5448"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5448.summary(lang)
puts Ara5448.privacy_note(lang)
puts
puts "== Ideas =="
Ara5448::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5448.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5448.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5448.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5448::Task.new("venue", true), Ara5448::Task.new("cake")]
guests = [Ara5448::Guest.new("Ana", 1, true), Ara5448::Guest.new("Bob", 1)]
moments = [Ara5448::Moment.new("19:00", "arrival"), Ara5448::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5448.tasks_done(tasks)}/#{tasks.size} (#{Ara5448.progress(Ara5448.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5448.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5448.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5448.budget_share(195.5, guests.size)}"
puts Ara5448.retrospective(moments, lang)
puts Ara5448.welcome("Allyson", lang)
