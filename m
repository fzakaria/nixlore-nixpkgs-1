From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fzf: update release notes with the change
Date: Mon, 09 Dec 2024 00:10:35 +0000
Message-ID: <363415.patch.661e8cc5f8fa@nixpkgs.nixlore.dev>
In-Reply-To: <363415@nixpkgs.nixlore.dev>
References: <363415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363415/commits/661e8cc5f8fac530e3a01848343a6fa76d11f386
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 982693d23f9b..0659d84bde30 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -115,4 +115,6 @@
 
 - `bind.cacheNetworks` now only controls access for recursive queries, where it previously controlled access for all queries.
 
+- `programs.fzf.keybindings` now supports the fish shell.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
