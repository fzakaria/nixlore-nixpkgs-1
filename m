From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)"
Date: Thu, 27 Feb 2025 07:07:12 +0000
Message-ID: <385486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#378393

xorg.xf86videointel doesn't build at this point.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385486
base-commit: 2092d8064405b2fd46722e883f9e8584eb1121c2
