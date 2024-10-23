From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webcord-vencord: switch to electron_31
Date: Wed, 23 Oct 2024 03:20:28 +0000
Message-ID: <350622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350622
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **webcord-vencord: switch to electron_31**

Replaces electron override of `webcord-vencord` to `electron_31` from
`electron_30`.

I wanted to switch to 32 to save some time inbetween manual bumps, but
unfortunately Electron 32 is not supported - this is annoying, but we have
always remained behind the regular Webcord package due to (classic) Electron
issues, so nothing new.

P.S. I wish to be free of Electron one day.

P.P.S. I've only tested with x86_64-linux, for which `webcord-vencord` builds and runs.

See: #350549

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350622
base-commit: aa1c556c891efe4b43aa87a2e32df977c389119e
