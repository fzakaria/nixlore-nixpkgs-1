From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `update-lingering` activation script is broken
Date: Thu, 25 Jan 2024 13:41:29 +0000
Message-ID: <283769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283769
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/260248#discussion_r1428504292

```
[ERROR]   stderr) Could not enable linger: Connection timed out
[ERROR]   stdout) Activation script snippet 'update-lingering' failed (123)
[ERROR]   stderr) Failed to list users: Connection timed out
[ERROR]   stderr) Unable to close the file handle to loginctl at /nix/store/hiw28n1i7mmr7sh7ds66g9nmxdbf7kdv-nixos-system-cetus-23.11pre-git/bin/switch-to-configuration line 890.
```

nixpkgs input: `github:NixOS/nixpkgs/093cffd33371b29257a4302206c214e87a0297ac`

cc @ToxicFrog @amaxine

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283769
