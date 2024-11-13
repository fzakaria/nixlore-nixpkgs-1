From: =?utf-8?b?6LCi6Ie06YKmIChYSUUgWmhpYmFuZyk=?= <Yeking@Red54.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rl-2505: ndppd: mention default rule method change
Date: Wed, 13 Nov 2024 07:18:13 +0000
Message-ID: <355605.patch.05985a6a0514@nixpkgs.nixlore.dev>
In-Reply-To: <355605@nixpkgs.nixlore.dev>
References: <355605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355605/commits/05985a6a05140f381269221eef009bc3b52b88f2
X-GitHub-Login: Red54
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: 谢致邦 (XIE Zhibang) <Yeking@Red54.com>
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 3a4f2f869a2f..2104500a7421 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -360,6 +360,8 @@
 
 - `programs.fzf.keybindings` now supports the fish shell.
 
+- `services.ndppd.proxies.<name>.rules.<name>.method` now defaults to "static".
+
 - `gerbera` now has wavpack support.
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
