# Command-line demo for ARA 5565 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5565"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5565.summary(lang)
puts Ara5565.privacy_note(lang)
puts
puts "== Ideas =="
Ara5565::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5565.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5565.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5565.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5565::Task.new("venue", true), Ara5565::Task.new("cake")]
guests = [Ara5565::Guest.new("Ana", 1, true), Ara5565::Guest.new("Bob", 1)]
moments = [Ara5565::Moment.new("19:00", "arrival"), Ara5565::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5565.tasks_done(tasks)}/#{tasks.size} (#{Ara5565.progress(Ara5565.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5565.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5565.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5565.budget_share(195.5, guests.size)}"
puts Ara5565.retrospective(moments, lang)
puts Ara5565.welcome("Allyson", lang)
