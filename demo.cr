# Command-line demo for ARA 4398 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4398"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4398.summary(lang)
puts Ara4398.privacy_note(lang)
puts
puts "== Ideas =="
Ara4398::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4398.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4398.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4398.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4398::Task.new("venue", true), Ara4398::Task.new("cake")]
guests = [Ara4398::Guest.new("Ana", 1, true), Ara4398::Guest.new("Bob", 1)]
moments = [Ara4398::Moment.new("19:00", "arrival"), Ara4398::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4398.tasks_done(tasks)}/#{tasks.size} (#{Ara4398.progress(Ara4398.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4398.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4398.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4398.budget_share(195.5, guests.size)}"
puts Ara4398.retrospective(moments, lang)
puts Ara4398.welcome("Allyson", lang)
