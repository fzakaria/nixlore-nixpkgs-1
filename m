From: "foldfree" <foldfree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shipwright: add aarch64-linux support
Date: Sat, 31 May 2025 10:17:30 +0000
Message-ID: <412639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412639
X-GitHub-Login: foldfree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried running the program on Asahi Linux (arm Linux on Apple Silicon) with `export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` and it just worked.

I think it is safe to add aarch64-linux support in the package definition.

@j0lol
@matteo-pacini

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412639
