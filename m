From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "mdevctl: 1.2.0 -> 1.3.0"
Date: Thu, 25 Jan 2024 19:26:01 +0000
Message-ID: <283817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283817
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#279910

The new version fails because it can't find /usr/lib/mdevctl/scripts.d/callouts/*.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283817
base-commit: e041a4bbea28101582ba3429d02b5e6febcf4bfc
