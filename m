From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-d2: 0.3.10 -> 0.3.11
Date: Fri, 11 Dec 2026 13:02:27 +0000
Message-ID: <600788.patch.549ac9578d0a@nixpkgs.nixlore.dev>
In-Reply-To: <600788@nixpkgs.nixlore.dev>
References: <600788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600788/commits/549ac9578d0af790e4d484eee7addfb72f1c3395
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
index 490e03f70f26..0f894d7ac31a 100644
--- a/pkgs/by-name/md/mdbook-d2/package.nix
+++ b/pkgs/by-name/md/mdbook-d2/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-d2";
-  version = "0.3.10";
+  version = "0.3.11";
 
   src = fetchFromGitHub {
     owner = "danieleades";
     repo = "mdbook-d2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-e7A7tvDr3Ze2+nMxCMqNkk7qbWOrqLtXA5W5pENuAv0=";
+    hash = "sha256-8XmPQ/+HjlvYFYvZ0XeNp7UW9SCDolo2ij0mMrc0C+4=";
   };
 
-  cargoHash = "sha256-8T6D0TsW3bLoqPoJPzz710ERziHOd4M3yfquWiyexGI=";
+  cargoHash = "sha256-S+fU5otT0UYQaGO3V2Pw3G0DLmUcj/xz/zSfk2VvL60=";
   doCheck = false;
 
   meta = {
