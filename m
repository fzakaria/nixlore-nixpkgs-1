From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gof5: 0.1.4 -> 0.1.5
Date: Wed, 02 Jul 2025 19:58:32 +0000
Message-ID: <421894.patch.5ea2a27c7d69@nixpkgs.nixlore.dev>
In-Reply-To: <421894@nixpkgs.nixlore.dev>
References: <421894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421894/commits/5ea2a27c7d69ab11e55534bcbfc3987715bd70a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gof5/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gof5/package.nix b/pkgs/by-name/go/gof5/package.nix
index d766ae3bd204..ae0da31368bd 100644
--- a/pkgs/by-name/go/gof5/package.nix
+++ b/pkgs/by-name/go/gof5/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "gof5";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "kayrus";
     repo = "gof5";
     rev = "v${version}";
-    sha256 = "10qh7rj8s540ghjdvymly53vny3n0qd0z0ixy24n026jjhgjvnpl";
+    sha256 = "sha256-tvahwd/UBKGYOXIgGwN98P4udcf6Bqrsy9mZ/3YVkvM=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-kTdAjNYp/qQnUhHaCD6Hn1MlMpUsWaRxTSHWSUf6Uz8=";
 
   # The tests are broken and apparently you need to uncomment some lines in the
   # code in order for it to work.
