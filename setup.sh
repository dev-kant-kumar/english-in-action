#!/bin/bash



echo "🚀 Creating english-in-action repository structure..."

# Create main directories
mkdir -p levels/{A1-beginner,A2-elementary,B1-intermediate,B2-upper-intermediate,C1-advanced,C2-mastery}
mkdir -p resources/{vocabulary,grammar,pronunciation,exercises,audio,flashcards}
mkdir -p assets/{images,videos,pdfs}

# Create situations directory structure
mkdir -p situations/{01-daily-life-and-home,02-travel-and-transportation,03-shopping-and-services,04-food-and-dining,05-workplace-and-professional,06-education-and-learning,07-healthcare-and-medical,08-banking-and-finance,09-government-and-legal,10-housing-and-accommodation,11-social-and-relationships,12-phone-and-digital-communication,13-entertainment-and-leisure,14-emergencies-and-problems,15-weather-and-environment,16-celebrations-and-events,17-parenting-and-childcare,18-fitness-and-wellness,19-automotive,20-technology-and-internet,21-religion-and-spirituality,22-volunteering-and-community,23-elderly-care}

# 01 - Daily Life and Home
mkdir -p situations/01-daily-life-and-home/{morning-routines,household-chores,cooking-and-meals,family-conversations,neighbors-and-community,pet-care,home-maintenance-and-repairs}

# 02 - Travel and Transportation
mkdir -p situations/02-travel-and-transportation/{airport-and-flights,hotels-and-accommodation,public-transport,taxis-and-rideshare,asking-for-directions,car-rental,immigration-and-customs,tourist-attractions,travel-emergencies}

# 03 - Shopping and Services
mkdir -p situations/03-shopping-and-services/{grocery-shopping,clothing-stores,electronics-stores,online-shopping,returns-and-complaints,bargaining-and-negotiating,salon-and-barbershop,dry-cleaning-and-laundry}

# 04 - Food and Dining
mkdir -p situations/04-food-and-dining/{restaurants-and-ordering,cafes-and-coffee-shops,fast-food,food-delivery,making-reservations,dietary-restrictions-and-allergies,paying-and-tipping,street-food-and-food-trucks}

# 05 - Workplace and Professional
mkdir -p situations/05-workplace-and-professional/{job-interviews,first-day-at-work,meetings-and-presentations,emails-and-written-communication,phone-and-video-calls,networking-and-small-talk,asking-for-help,giving-and-receiving-feedback,negotiating-salary,resignation-and-farewell,working-remotely,dealing-with-deadlines,office-conflicts}

# 06 - Education and Learning
mkdir -p situations/06-education-and-learning/{classroom-interactions,asking-teachers-questions,group-projects,presentations-and-speeches,exams-and-assignments,library-usage,online-courses,parent-teacher-meetings,graduation-and-ceremonies}

# 07 - Healthcare and Medical
mkdir -p situations/07-healthcare-and-medical/{doctor-appointments,describing-symptoms,pharmacy-and-medications,dentist-visits,eye-care-and-optician,mental-health,hospital-and-emergency-room,health-insurance,calling-an-ambulance}

# 08 - Banking and Finance
mkdir -p situations/08-banking-and-finance/{opening-a-bank-account,atm-usage,loans-and-mortgages,currency-exchange,paying-bills,investment-basics,reporting-lost-stolen-cards,understanding-statements}

# 09 - Government and Legal
mkdir -p situations/09-government-and-legal/{applying-for-id-passport,visa-applications,police-interactions,reporting-crimes,court-and-legal-matters,voting,tax-filing,citizenship-and-immigration}

# 10 - Housing and Accommodation
mkdir -p situations/10-housing-and-accommodation/{apartment-hunting,talking-to-landlords,signing-leases,roommate-conversations,utility-setup,moving-in-and-out,reporting-maintenance-issues,buying-property}

# 11 - Social and Relationships
mkdir -p situations/11-social-and-relationships/{introducing-yourself,making-friends,small-talk-and-ice-breakers,invitations,dating-and-romantic-relationships,apologizing-and-forgiving,giving-compliments,expressing-opinions,agreeing-and-disagreeing,consoling-someone,celebrating-events,condolences-and-funerals}

# 12 - Phone and Digital Communication
mkdir -p situations/12-phone-and-digital-communication/{making-phone-calls,voicemail-messages,text-messaging-etiquette,video-calls,social-media-interactions,email-writing,customer-service-calls,technical-support}

# 13 - Entertainment and Leisure
mkdir -p situations/13-entertainment-and-leisure/{movies-and-cinema,concerts-and-events,sports-and-gym,hobbies-discussions,gaming,museums-and-galleries,parks-and-outdoor-activities,clubs-and-nightlife,book-clubs-and-reading}

# 14 - Emergencies and Problems
mkdir -p situations/14-emergencies-and-problems/{calling-emergency-services,reporting-accidents,lost-and-found,theft-and-robbery,natural-disasters,car-breakdowns,medical-emergencies,fire-emergencies,asking-for-urgent-help}

# 15 - Weather and Environment
mkdir -p situations/15-weather-and-environment/{discussing-weather,weather-warnings,climate-conversations,seasonal-activities}

# 16 - Celebrations and Events
mkdir -p situations/16-celebrations-and-events/{birthday-parties,weddings,holidays,religious-ceremonies,graduation-parties,baby-showers,funerals-and-memorials,national-celebrations}

# 17 - Parenting and Childcare
mkdir -p situations/17-parenting-and-childcare/{talking-to-children,school-communication,daycare-and-babysitters,pediatrician-visits,playdates,discipline-conversations,teen-discussions}

# 18 - Fitness and Wellness
mkdir -p situations/18-fitness-and-wellness/{gym-conversations,personal-trainers,yoga-and-fitness-classes,nutrition-discussions,mental-wellness,spa-and-massage,sports-teams}

# 19 - Automotive
mkdir -p situations/19-automotive/{buying-a-car,gas-stations,mechanic-and-repairs,car-wash,parking,traffic-stops,accidents-and-insurance,driving-lessons}

# 20 - Technology and Internet
mkdir -p situations/20-technology-and-internet/{tech-support,buying-gadgets,software-issues,internet-problems,smart-home-devices,cybersecurity-basics}

# 21 - Religion and Spirituality
mkdir -p situations/21-religion-and-spirituality/{places-of-worship,religious-discussions,spiritual-conversations,interfaith-dialogue}

# 22 - Volunteering and Community
mkdir -p situations/22-volunteering-and-community/{joining-volunteer-groups,community-events,charity-work,neighborhood-meetings}

# 23 - Elderly Care
mkdir -p situations/23-elderly-care/{talking-with-elderly,retirement-homes,medical-care-for-seniors,end-of-life-conversations}

# Create README files for each situation folder
for dir in situations/*/; do
    situation_name=$(basename "$dir" | sed 's/^[0-9]*-//' | sed 's/-/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
    echo "# $situation_name" > "${dir}README.md"
    echo "" >> "${dir}README.md"
    echo "Learn practical English for $situation_name scenarios." >> "${dir}README.md"
    echo "" >> "${dir}README.md"
    echo "## Sub-topics" >> "${dir}README.md"
    echo "" >> "${dir}README.md"
    for subdir in "${dir}"*/; do
        if [ -d "$subdir" ]; then
            subtopic=$(basename "$subdir" | sed 's/-/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
            echo "- [$subtopic](./$( basename "$subdir"))" >> "${dir}README.md"
        fi
    done
done

# Create README for each sub-situation
find situations -mindepth 3 -type d | while read subdir; do
    subtopic=$(basename "$subdir" | sed 's/-/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
    cat > "${subdir}/README.md" << EOF
# $subtopic

## 🎯 Learning Objectives
- Key vocabulary for this situation
- Common phrases and expressions
- Cultural tips and etiquette

## 📚 Levels

| Level | Content |
|-------|---------|
| A1 | [Beginner](./A1-beginner.md) |
| A2 | [Elementary](./A2-elementary.md) |
| B1 | [Intermediate](./B1-intermediate.md) |
| B2 | [Upper Intermediate](./B2-upper-intermediate.md) |
| C1 | [Advanced](./C1-advanced.md) |
| C2 | [Mastery](./C2-mastery.md) |

## 🗣️ Key Vocabulary
<!-- Add vocabulary list here -->

## 💬 Common Phrases
<!-- Add common phrases here -->

## 🎭 Sample Dialogues
<!-- Add dialogues here -->

## ✏️ Practice Exercises
<!-- Add exercises here -->

## 🎧 Audio Resources
<!-- Add audio links here -->
EOF
done

# Create level-specific template files in each sub-situation
find situations -mindepth 3 -type d | while read subdir; do
    subtopic=$(basename "$subdir" | sed 's/-/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')

    for level in "A1-beginner" "A2-elementary" "B1-intermediate" "B2-upper-intermediate" "C1-advanced" "C2-mastery"; do
        level_name=$(echo $level | sed 's/-/ - /' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
        cat > "${subdir}/${level}.md" << EOF
# $subtopic - $level_name

## 🎯 Learning Goals
<!-- Specific goals for this level -->

## 📝 Vocabulary

| Word/Phrase | Meaning | Example |
|-------------|---------|---------|
| | | |

## 💬 Useful Expressions
<!-- Level-appropriate expressions -->

## 🎭 Dialogue

### Situation:
<!-- Sample dialogue -->

## 📖 Grammar Focus
<!-- Relevant grammar for this level -->

## ✏️ Exercises

### Exercise 1: Fill in the Blanks
<!-- Add exercise -->

### Exercise 2: Role Play
<!-- Add exercise -->

### Exercise 3: Listening
<!-- Add exercise -->

## 🔗 Related Topics
<!-- Links to related situations -->
EOF
    done
done

# Create README for levels directory
cat > levels/README.md << 'EOF'
# English Proficiency Levels (CEFR)

This repository follows the Common European Framework of Reference for Languages (CEFR).

## 📊 Level Overview

| Level | Name | Description |
|-------|------|-------------|
| A1 | Beginner | Can understand and use basic phrases. Can introduce themselves. |
| A2 | Elementary | Can communicate in simple, routine tasks. Can describe background. |
| B1 | Intermediate | Can deal with most travel situations. Can describe experiences. |
| B2 | Upper Intermediate | Can interact with fluency. Can explain viewpoints on issues. |
| C1 | Advanced | Can use language flexibly. Can produce well-structured text. |
| C2 | Mastery | Can understand virtually everything. Can express with precision. |

## 🎯 Choose Your Level

- [A1 - Beginner](./A1-beginner)
- [A2 - Elementary](./A2-elementary)
- [B1 - Intermediate](./B1-intermediate)
- [B2 - Upper Intermediate](./B2-upper-intermediate)
- [C1 - Advanced](./C1-advanced)
- [C2 - Mastery](./C2-mastery)
EOF

# Create README for each level
for level_dir in levels/*/; do
    level=$(basename "$level_dir")
    level_name=$(echo $level | sed 's/-/ - /' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')
    cat > "${level_dir}README.md" << EOF
# $level_name

## 📚 What You'll Learn at This Level

### Grammar Topics
<!-- Add grammar topics -->

### Vocabulary Range
<!-- Add vocabulary expectations -->

### Communication Skills
<!-- Add communication skills -->

## 🗂️ Situations by Level
Browse all situations available at this level:

<!-- Auto-generated links will go here -->

## 📖 Recommended Study Path
<!-- Add study recommendations -->
EOF
done

# Create main README.md
cat > README.md << 'EOF'
# 🌍 English in Action

> **Practical English for Real-Life Situations**

Learn English the way you'll actually use it — through real-world scenarios, from ordering coffee to negotiating salaries.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)
[![Contributors](https://img.shields.io/badge/contributors-welcome-blue.svg)](https://github.com/yourusername/english-in-action/graphs/contributors)

## 🎯 Why This Repository?

Most English courses teach grammar rules. We teach you **how to actually communicate** in situations you'll face every day.

- ✅ **Situation-based learning** — Learn what to say at the doctor, in a job interview, or at a restaurant
- ✅ **All levels covered** — From complete beginner (A1) to mastery (C2)
- ✅ **Real dialogues** — Authentic conversations, not textbook examples
- ✅ **Cultural tips** — Understand not just *what* to say, but *how* to say it
- ✅ **100% Free & Open Source** — Forever

## 📊 Proficiency Levels

| Level | CEFR | Description |
|-------|------|-------------|
| 🌱 | A1 - Beginner | Basic phrases, introductions, simple questions |
| 🌿 | A2 - Elementary | Everyday situations, simple conversations |
| 🌳 | B1 - Intermediate | Travel, work basics, expressing opinions |
| 🌲 | B2 - Upper Intermediate | Complex discussions, professional contexts |
| 🏔️ | C1 - Advanced | Fluent expression, nuanced communication |
| ⭐ | C2 - Mastery | Near-native proficiency, sophisticated usage |

## 🗂️ Life Situations Covered

### Daily Life
- 🏠 [Daily Life & Home](./situations/01-daily-life-and-home)
- 🍽️ [Food & Dining](./situations/04-food-and-dining)
- 🛒 [Shopping & Services](./situations/03-shopping-and-services)
- 🌤️ [Weather & Environment](./situations/15-weather-and-environment)

### Travel & Getting Around
- ✈️ [Travel & Transportation](./situations/02-travel-and-transportation)
- 🚗 [Automotive](./situations/19-automotive)
- 🏨 [Housing & Accommodation](./situations/10-housing-and-accommodation)

### Work & Education
- 💼 [Workplace & Professional](./situations/05-workplace-and-professional)
- 🎓 [Education & Learning](./situations/06-education-and-learning)

### Health & Wellness
- 🏥 [Healthcare & Medical](./situations/07-healthcare-and-medical)
- 💪 [Fitness & Wellness](./situations/18-fitness-and-wellness)
- 👴 [Elderly Care](./situations/23-elderly-care)

### Money & Official Matters
- 🏦 [Banking & Finance](./situations/08-banking-and-finance)
- 🏛️ [Government & Legal](./situations/09-government-and-legal)

### Social Life
- 👥 [Social & Relationships](./situations/11-social-and-relationships)
- 📱 [Phone & Digital Communication](./situations/12-phone-and-digital-communication)
- 🎉 [Celebrations & Events](./situations/16-celebrations-and-events)
- 🎬 [Entertainment & Leisure](./situations/13-entertainment-and-leisure)

### Family & Community
- 👶 [Parenting & Childcare](./situations/17-parenting-and-childcare)
- 🤝 [Volunteering & Community](./situations/22-volunteering-and-community)
- ⛪ [Religion & Spirituality](./situations/21-religion-and-spirituality)

### Problems & Emergencies
- 🚨 [Emergencies & Problems](./situations/14-emergencies-and-problems)
- 💻 [Technology & Internet](./situations/20-technology-and-internet)

## 🚀 How to Use This Repository

### For Self-Study
1. **Assess your level** — Take a [CEFR test](https://www.efset.org/quick-check/) to know where you stand
2. **Choose a situation** — Pick something relevant to your life right now
3. **Start at your level** — Each situation has content for all 6 levels
4. **Practice actively** — Use the dialogues, do the exercises, record yourself

### For Teachers
- Use situations as lesson plans
- Assign specific dialogues for homework
- Create role-play activities from our scenarios
- Contribute your own materials!

## 📁 Repository Structure

```
english-in-action/
├── 📂 levels/              # Content organized by proficiency level
│   ├── A1-beginner/
│   ├── A2-elementary/
│   ├── B1-intermediate/
│   ├── B2-upper-intermediate/
│   ├── C1-advanced/
│   └── C2-mastery/
├── 📂 situations/          # Real-life scenarios (main content)
│   ├── 01-daily-life-and-home/
│   ├── 02-travel-and-transportation/
│   └── ... (23 categories)
├── 📂 resources/           # Additional learning materials
│   ├── vocabulary/
│   ├── grammar/
│   ├── pronunciation/
│   └── exercises/
└── 📂 assets/              # Media files
    ├── images/
    ├── audio/
    └── videos/
```

## 🤝 Contributing

We welcome contributions from:
- 🌍 **Native speakers** — Help make dialogues more natural
- 👩‍🏫 **English teachers** — Add professional exercises and tips
- 🎓 **Learners** — Share what confuses you, suggest situations
- 💻 **Developers** — Improve structure, add features

See [CONTRIBUTING.md](./CONTRIBUTING.md) for guidelines.

## 📜 License

This project is licensed under the MIT License — use it, share it, improve it!

## ⭐ Star This Repo!

If this helps you learn English, please ⭐ star this repository and share it with others!

---

<p align="center">
  <b>Learning English should be practical, not painful.</b><br>
  Made with ❤️ by the global community
</p>
EOF

# Create CONTRIBUTING.md
cat > CONTRIBUTING.md << 'EOF'
# Contributing to English in Action

Thank you for your interest in contributing! 🎉

## How to Contribute

### 1. Adding New Content
- Follow the existing folder structure
- Use the templates provided in each situation folder
- Ensure content is appropriate for the specified level

### 2. Improving Existing Content
- Fix grammar or spelling errors
- Make dialogues more natural
- Add cultural context

### 3. Translations
- Help translate content to other languages
- Maintain a subfolder for each language

### 4. Reporting Issues
- Use GitHub Issues to report problems
- Be specific about what needs improvement

## Content Guidelines

- Use inclusive, respectful language
- Avoid slang that's too regional (unless noted)
- Include both British and American English variations where relevant
- Always provide context for phrases

## Pull Request Process

1. Fork the repository
2. Create a new branch (`git checkout -b feature/your-feature`)
3. Commit your changes (`git commit -m 'Add some feature'`)
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a Pull Request

Thank you for helping make English learning accessible to everyone! 🌍
EOF

# Create LICENSE file
cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2025 English in Action Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
# OS files
.DS_Store
Thumbs.db

# Editor files
*.swp
*.swo
.vscode/
.idea/

# Temporary files
*.tmp
*.temp

# Node modules (if using any tools)
node_modules/
EOF

# Count created items
dir_count=$(find . -type d | wc -l)
file_count=$(find . -type f | wc -l)

echo ""
echo "✅ Repository structure created successfully!"
echo "📁 Directories created: $dir_count"
echo "📄 Files created: $file_count"
echo ""
echo "📋 Next steps:"
echo "   1. cd english-in-action"
echo "   2. git init"
echo "   3. git add ."
echo "   4. git commit -m 'Initial commit: Repository structure'"
echo "   5. Create repo on GitHub and push!"
echo ""
echo "🚀 Happy teaching and learning!"
