From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "directx-headers: 1.611.0 -> 1.613.0"
Date: Tue, 12 Mar 2024 17:22:12 +0000
Message-ID: <295368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295368
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#295088

Breaks Mesa build, see https://gitlab.freedesktop.org/mesa/mesa/-/issues/10803

---
GitHub: https://github.com/NixOS/nixpkgs/pull/295368
base-commit: 1cef2a1be7ae3b22cfb3d11d8a30065eb1efe1dc
