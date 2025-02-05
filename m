From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kvmfr: No longer compiles with kernel 6.13 due to MODULE_IMPORT_NS change
Date: Wed, 05 Feb 2025 06:00:05 +0000
Message-ID: <379503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379503
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix: https://github.com/gnif/LookingGlass/pull/1149

Apparently, there are no compatibility issues for any older kernels supported by the module either.

I tried applying the patch myself but couldn't get it to apply cleanly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379503
