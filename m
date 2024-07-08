From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] hexchat: fix build
Date: Mon, 08 Jul 2024 21:20:16 +0000
Message-ID: <325649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325649
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hexchat: fix build

refactor:
- order by phases
- order by alphabet
- removed nested with
- nixfmt
- replace sha256 with hash
- move from top-level to by-name

Won't fix: (no time, not a priority)
- strictDeps (tried but was taking too long)
- pkgsCross.aarch64-multiplatform.hexchat is failing to build: https://termbin.com/3lnqf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/325649
base-commit: 00ffb0f87fcc7d6660a271dae8b540a83733b97f
