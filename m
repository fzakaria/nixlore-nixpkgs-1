From: "fbettag" <fbettag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 00:24:29 +0000
Message-ID: <352502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds downloading of the macos dmg and adds the .app file.

Basically looked at how signal-desktop is being packaged for darwin and adopted that style for this.

Tested in a flake on macos. If someone could test that the linux portion still works, that would be great, but i didn't touch that file itself, just renamed it from 4.nix to 4-linux.nix and put in my own default.nix (again, signal-desktop style)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/352502
base-commit: 50f4b2d2a0bf6ae0e625e36eb47e59f1abd85342
