From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependency (fish) for xonsh.xontribs.xontrib-fish-completer
Date: Sun, 25 May 2025 00:01:27 +0000
Message-ID: <410669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410669
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [xonsh.xontribs.xontrib-fish-completer package](https://github.com/NixOS/nixpkgs/tree/8158addeaeb69921e8b474a81fafb7d97ded2850/pkgs/by-name/xo/xonsh/xontribs/xontrib-fish-completer) uses https://github.com/xonsh/xontrib-fish-completer but it doesn't install fish which is [apparently required](https://github.com/xonsh/xontrib-fish-completer#:~:text=First%20of%20all%20install%20fish%20shell.).

Tagging @Infinidoge, @greg-hellings

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410669
