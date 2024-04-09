From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "kdePackages.kglobalacceld: hack around ksycoca breakage"
Date: Tue, 09 Apr 2024 05:29:07 +0000
Message-ID: <302755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302755
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#302271

Turns out it doesn't actually help, so don't add complexity.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/302755
base-commit: 68e38f42b71b535e291b81a7cf1e40fa010db3ff
