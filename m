From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: add Silvermont support, remove incorrect AES support
Date: Mon, 11 Nov 2024 04:29:52 +0000
Message-ID: <355127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355127
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Silvermont support.

According to [gcc manual](https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html), Nehalem, Westmere, Sandybridge, Ivybridge, Haswell and Broadwell have no AES support, so I remove it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/355127
base-commit: e635cf8d9fb548dd4190988696621180a3114601
