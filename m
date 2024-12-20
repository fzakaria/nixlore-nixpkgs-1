From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vimPlugins: cleanup unused inputs
Date: Fri, 20 Dec 2024 02:35:04 +0000
Message-ID: <366698.patch.056000897aea@nixpkgs.nixlore.dev>
In-Reply-To: <366698@nixpkgs.nixlore.dev>
References: <366698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366698/commits/056000897aeac9ac96e18a75708b82c758d7f43e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/overrides.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index db4f196701c0..d2a6a05a83c3 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -27,10 +27,8 @@
   deno,
   direnv,
   duckdb,
-  fish,
   fzf,
   gawk,
-  git,
   himalaya,
   htop,
   jq,
@@ -43,7 +41,6 @@
   nim1,
   nodePackages,
   openscad,
-  pandoc,
   parinfer-rust,
   phpactor,
   ranger,
