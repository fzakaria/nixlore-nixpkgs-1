From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hqplayerd
Date: Fri, 21 Jun 2024 14:13:57 +0000
Message-ID: <321528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321528
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#hqplayerd

### Build log
```
error: cannot download hqplayerd-5.5.0-13.fc37.x86_64.rpm from any mirror
```

### Additional context

* 5.7.2-19 is out. URL has changed.
  - New URL is: https://signalyst.com/bins/fc39/hqplayer5desktop-5.7.2-19.fc39.x86_64.rpm
  - I did try to fix package further, but there other errors. And I don't have much context regarding the application.
  - As I'm not a user of such package. My preference is to mark package broken because it is showing in builds, creating false positives.

### Notify maintainers

CC @lovesegfault

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321528
