From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/minver: bump to nix 2.18.0
Date: Sun, 13 Apr 2025 20:42:44 +0000
Message-ID: <398444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398444
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved sentence:

**This version was released in September 2023**, which should provide **users with sufficient time to upgrade**.

Bumping to this version allows us to use unsafeDiscardReferences for NixOS images. Additionally, the current minimum version (2.3.17) contains **several unpatched security vulnerabilities** as documented in the Nix security advisories. While not all vulnerabilities apply to version 2.3, maintaining an older version requirement would force us to run that same version for regression testing, which is problematic from a security perspective.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398444
base-commit: 0f9e4976e15f6908e18dc538fd74de9e4e930ffd
