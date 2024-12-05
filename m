From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elan: fix for Lean >= 4.16.0
Date: Thu, 05 Dec 2024 12:28:23 +0000
Message-ID: <362062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362062
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Lean 4.16.0, `lake` does not call `leanc` anymore, so we create a `cc` wrapper for it instead (thus no change for older toolchains).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362062
base-commit: 3611f5d63a19e471b92a4782b4f333f93ae5e440
