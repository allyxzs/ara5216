# Command-line demo for ARA 5216 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5216"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5216.summary(lang)
puts Ara5216.privacy_note(lang)
puts
puts "== Ideas =="
Ara5216::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5216.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5216.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5216.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5216::Task.new("venue", true), Ara5216::Task.new("cake")]
guests = [Ara5216::Guest.new("Ana", 1, true), Ara5216::Guest.new("Bob", 1)]
moments = [Ara5216::Moment.new("19:00", "arrival"), Ara5216::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5216.tasks_done(tasks)}/#{tasks.size} (#{Ara5216.progress(Ara5216.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5216.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5216.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5216.budget_share(195.5, guests.size)}"
puts Ara5216.retrospective(moments, lang)
puts Ara5216.welcome("Allyson", lang)
