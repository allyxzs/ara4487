# Command-line demo for ARA 4487 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4487"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4487.summary(lang)
puts Ara4487.privacy_note(lang)
puts
puts "== Ideas =="
Ara4487::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4487.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4487.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4487.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4487::Task.new("venue", true), Ara4487::Task.new("cake")]
guests = [Ara4487::Guest.new("Ana", 1, true), Ara4487::Guest.new("Bob", 1)]
moments = [Ara4487::Moment.new("19:00", "arrival"), Ara4487::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4487.tasks_done(tasks)}/#{tasks.size} (#{Ara4487.progress(Ara4487.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4487.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4487.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4487.budget_share(195.5, guests.size)}"
puts Ara4487.retrospective(moments, lang)
puts Ara4487.welcome("Allyson", lang)
