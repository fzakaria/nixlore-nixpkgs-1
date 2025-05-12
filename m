From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicacy: 3.2.4 -> 3.2.5
Date: Mon, 12 May 2025 08:22:06 +0000
Message-ID: <406390.patch.b61e0554644e@nixpkgs.nixlore.dev>
In-Reply-To: <406390@nixpkgs.nixlore.dev>
References: <406390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406390/commits/b61e0554644efd707d8dbce21acbf324eef3daba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicacy/package.nix b/pkgs/by-name/du/duplicacy/package.nix
index d1a4ea570da7..1901128fa41f 100644
--- a/pkgs/by-name/du/duplicacy/package.nix
+++ b/pkgs/by-name/du/duplicacy/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "duplicacy";
-  version = "3.2.4";
+  version = "3.2.5";
 
   src = fetchFromGitHub {
     owner = "gilbertchen";
     repo = "duplicacy";
     rev = "v${version}";
-    hash = "sha256-JxBS40g97GPTzKXW+k0RrwLBuK4ItLvnVHzBZRSOEIM=";
+    hash = "sha256-PS1vN5XkyihiiahIdzJmzdr1yyJMkzCpVbXgbZL2jHE=";
   };
 
   vendorHash = "sha256-4M/V4vP9XwHBkZ6UwsAxZ81YAzP4inuNC5yI+5ygQsA=";
