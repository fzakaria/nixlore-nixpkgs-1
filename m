From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kool: 3.4.0 -> 3.5.0
Date: Thu, 22 May 2025 19:57:23 +0000
Message-ID: <409870.patch.08a4c225d592@nixpkgs.nixlore.dev>
In-Reply-To: <409870@nixpkgs.nixlore.dev>
References: <409870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409870/commits/08a4c225d5922b1d66926fe694c9d764109740a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kool/package.nix b/pkgs/by-name/ko/kool/package.nix
index 5a419b22c44f..8ad93a44e022 100644
--- a/pkgs/by-name/ko/kool/package.nix
+++ b/pkgs/by-name/ko/kool/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule rec {
   pname = "kool";
-  version = "3.4.0";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "kool-dev";
     repo = "kool";
     rev = version;
-    hash = "sha256-UVdkymG9Ni83NhGRAXalJiLbpn3xzNl0quew+vDfyec=";
+    hash = "sha256-iB/9owaBNQVzdA4edrx0zl+COs7yVLs61Mij5kfjEhg=";
   };
 
-  vendorHash = "sha256-3PLSFPL0S18Bb6CB4UOgtRcUMbePHweDlrpAIhTho7M=";
+  vendorHash = "sha256-IqUkIf0uk4iUTedTO5xRzjmJwHS+p6apo4E0WEEU6cc=";
 
   ldflags = [
     "-s"
