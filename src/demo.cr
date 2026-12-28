# Command-line demo for ARA 5758 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5758"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5758.summary(lang)
puts Ara5758.privacy_note(lang)
puts
puts "== Ideas =="
Ara5758::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5758.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5758.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5758.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5758::Task.new("venue", true), Ara5758::Task.new("cake")]
guests = [Ara5758::Guest.new("Ana", 1, true), Ara5758::Guest.new("Bob", 1)]
moments = [Ara5758::Moment.new("19:00", "arrival"), Ara5758::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5758.tasks_done(tasks)}/#{tasks.size} (#{Ara5758.progress(Ara5758.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5758.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5758.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5758.budget_share(195.5, guests.size)}"
puts Ara5758.retrospective(moments, lang)
puts Ara5758.welcome("Allyson", lang)
