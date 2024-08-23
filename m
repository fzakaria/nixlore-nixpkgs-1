From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Knotes does not save setting changes made in main 'configure knotes' window
Date: Fri, 23 Aug 2024 02:25:34 +0000
Message-ID: <336665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336665
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I right-click the KNotes tray icon and select 'Configure KNotes,' I try to adjust settings, for example like those in the 'Display' tab, but the changes don't apply. After reopening the 'Configure Knotes' window, the settings revert to their default values continuously.

The only way I can successfully change display settings is by right-clicking the top bar of an open, saved note, selecting 'Preferences,' and modifying the display settings for that specific note individually.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Right click Knotes tray icon and go to 'configure knotes'
2. Try to change 'display tab' visual settings and apply them.
3. Check notes to see the changes do not apply.

### Expected behavior
All settings in 'configure knotes' should apply on first attempt.

### Additional context
This issue of settings not saving appears to be in most of the 'configure knotes' tabs.
This is occurring on both `kdePackages.knotes` stable and unstable. 

### Notify maintainers
@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336665
