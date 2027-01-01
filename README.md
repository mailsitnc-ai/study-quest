# ⚔️ Study Quest

Turn your notes into an RPG and prep for exams. Upload notes, past papers (even screen recordings),
fight monsters made of your flashcards, sit timed MYP-style papers that are marked for you, and listen to
**AI podcasts** made from your own notes — with a **Road to a 7** after every paper.

## 🎧 Podcasts

Sage turns your notes into a two-host conversation you can listen to while you revise.

- **In a notebook** — a *learning podcast*: Sage teaches the topic from your notes, with a second host asking
  the questions a student would ask.
- **In a spellbook** — a *revision podcast* covering the whole unit, ending with exam technique and what
  earns the top band.

Playback uses your device's own voices (nothing is sent to a speech service), so it works offline once the
episode is made. Every episode keeps a readable transcript you can scroll, copy, or read along with. Then
switch to **🃏 Train** to revise with flashcards or sit a **📜 paper** to practise what you heard.

Podcasts need an AI key, like the rest of Sage.

## Play it

### Option 1: in your browser (any laptop, nothing to install)

**👉 https://mailsitnc-ai.github.io/study-quest/**

Works in Chrome, Edge, Safari, Firefox and Brave, on Windows, Mac, Linux and Chromebook. Your progress is
saved in that browser on that laptop.

### Option 2: the desktop app

Download the file for your laptop from **[Releases](https://github.com/mailsitnc-ai/study-quest/releases/latest)**:

| Laptop | Download |
|---|---|
| Windows | `Study-Quest-Windows-Setup.exe` |
| Mac (M1/M2/M3/M4) | `Study-Quest-Mac-AppleSilicon.dmg` |
| Mac (Intel) | `Study-Quest-Mac-Intel.dmg` |
| Linux | `Study-Quest-Linux-x64.tar.gz` |

**Opening it the first time.** The app isn't signed, so your computer will warn you once:

- **Windows:** double-click the Setup file; it installs Study Quest and adds a desktop shortcut. If "Windows protected your PC"
  appears, click **More info → Run anyway**.
- **Mac:** open the `.dmg` and drag `Study Quest` onto the Applications folder. If macOS says it can't be opened, run this
  in Terminal once, then open it normally:
  ```bash
  xattr -cr "/Applications/Study Quest.app"
  ```
- **Linux:** `tar -xzf Study-Quest-Linux-x64.tar.gz`, then run `./study-quest` inside the folder.

### Updating

Your progress, notebooks, spellbooks, past papers and API keys are stored separately from the app, so
**updating never loses anything.**

- **Desktop app:** when a new version is out, an **⬆️ Update** button appears in the top bar (or go to
  **Hero → Updates → Check for updates**). One click saves a backup and updates in place, with no reinstall.
- **Browser version:** it's always the latest; just reload the page.

## The AI tutor (Sage)

Sage writes your cards and papers using **your own** free AI keys. Never share keys with anyone.

1. Open the **Sage** tab in the app.
2. Pick a provider. **Groq** is free and fast (get a key at console.groq.com); Gemini and others work too.
3. Paste your key(s). They stay on your laptop only, inside the app or browser.

No keys? You can still play with the cards you make yourself. An optional offline model works if you
install [Ollama](https://ollama.com), but its papers are much simpler.

## For developers

The whole game is `index.html` (+ `decks.js`). The desktop app is a small Electron shell in `desktop/`.

```bash
cd desktop
npm install
npm start            # run the desktop app
npm run build        # build for this computer → desktop/dist/
```

Automatic builds for every platform: move `desktop/ci/desktop-builds.yml` to `.github/workflows/`
(easiest from the GitHub website: **Add file → Create new file**, paste it in). After that, pushing a version
tag (`git tag v1.0.1 && git push --tags`) builds Windows, Mac and Linux downloads into a Release.
