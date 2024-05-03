From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xonsh: wrong version of prompt-toolkit library
Date: Fri, 03 May 2024 19:07:18 +0000
Message-ID: <308868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308868
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Xonsh [currently requires](https://github.com/xonsh/xonsh/blob/c3cd47e1da46c94e8678a389d5c758311cfb8f24/pyproject.toml#L86) `prompt-toolkit>=3.0.29,<3.0.41` because of https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1853

However, in unstable the [xonsh package](https://github.com/NixOS/nixpkgs/blob/63c3a29ca82437c87573e4c6919b09a24ea61b0f/pkgs/by-name/xo/xonsh/unwrapped.nix#L34) is using [v3.0.43](https://github.com/NixOS/nixpkgs/blob/63c3a29ca82437c87573e4c6919b09a24ea61b0f/pkgs/development/python-modules/prompt-toolkit/default.nix#L12)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308868
