From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maestral-gui: `maestral_qt` crashes on wayland, uses obsolete build env
Date: Tue, 21 Nov 2023 14:48:20 +0000
Message-ID: <268977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268977
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. start `maestral_qt` on `wayland`
2. observe crash (coredump)

The behaviour is very similar to a previous bug: #98067

### Expected behavior

Doesn't crash on startup.

### Notify maintainers

@peterhoeg @SFrijters

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268977
