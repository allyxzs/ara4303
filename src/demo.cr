# Command-line demo for ARA 4303 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4303"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4303.summary(lang)
puts Ara4303.privacy_note(lang)
puts
puts "== Ideas =="
Ara4303::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4303.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4303.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4303.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4303::Task.new("venue", true), Ara4303::Task.new("cake")]
guests = [Ara4303::Guest.new("Ana", 1, true), Ara4303::Guest.new("Bob", 1)]
moments = [Ara4303::Moment.new("19:00", "arrival"), Ara4303::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4303.tasks_done(tasks)}/#{tasks.size} (#{Ara4303.progress(Ara4303.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4303.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4303.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4303.budget_share(195.5, guests.size)}"
puts Ara4303.retrospective(moments, lang)
puts Ara4303.welcome("Allyson", lang)
