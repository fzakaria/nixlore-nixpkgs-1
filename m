From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plex-Desktop changes terminal exec command with each version update
Date: Tue, 01 Oct 2024 00:40:50 +0000
Message-ID: <345618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345618
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Every time `plex-desktop` updates to a new version, the execute command for plex in terminal changes because the terminal command includes the version number rather than just `plex-desktop`.

This is a pain for reproducibility and home-manager customization, as all exec strings must be edited in order for pinned icons to launch plex.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to execute plex-desktop in the terminal without version number, and it won't execute.

### Expected behavior
`Plex-desktop` should execute in terminal with just `plex-desktop`

### Notify maintainers
@detroyejr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345618
