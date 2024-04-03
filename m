From: "0Supa" <supa.codes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] chatterino2: use `callPackage` directly
Date: Wed, 03 Apr 2024 17:18:15 +0000
Message-ID: <301301.patch.943b7323ece9@nixpkgs.nixlore.dev>
In-Reply-To: <301301@nixpkgs.nixlore.dev>
References: <301301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301301/commits/943b7323ece9aabedb9ea1063a75f4598c1e4dad
X-GitHub-Login: Julia-Roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca6d5f8c3748..f809bd122f07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35811,7 +35811,7 @@ with pkgs;
     xwaylandSupport = false;
   };
 
-  chatterino2 = qt6Packages.callPackage ../applications/networking/instant-messengers/chatterino2 {
+  chatterino2 = callPackage ../applications/networking/instant-messengers/chatterino2 {
     stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
   };
 
