# Command-line demo for ARA 4055 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4055"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4055.summary(lang)
puts Ara4055.privacy_note(lang)
puts
puts "== Ideas =="
Ara4055::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4055.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4055.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4055.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4055::Task.new("venue", true), Ara4055::Task.new("cake")]
guests = [Ara4055::Guest.new("Ana", 1, true), Ara4055::Guest.new("Bob", 1)]
moments = [Ara4055::Moment.new("19:00", "arrival"), Ara4055::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4055.tasks_done(tasks)}/#{tasks.size} (#{Ara4055.progress(Ara4055.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4055.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4055.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4055.budget_share(195.5, guests.size)}"
puts Ara4055.retrospective(moments, lang)
puts Ara4055.welcome("Allyson", lang)
