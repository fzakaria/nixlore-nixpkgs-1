From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: floorp: regression regarding PWA functionality
Date: Sun, 28 Jul 2024 21:14:53 +0000
Message-ID: <330733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330733
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blame/b73c2221a46c13557b1b3be9c2070cc42cf01eb3/pkgs/applications/networking/browsers/floorp/default.nix#L41

This line actually results in the following (taken from the debugger):
![image](https://github.com/user-attachments/assets/bf9a632d-47cc-4c65-b5b0-8360ab091c68)
with the variable `floorp` obviously being undefined.

Judging by the comment this is probably meant to be in quotes.

@christoph-heiss

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330733
