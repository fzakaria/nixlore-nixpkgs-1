From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! python3.pkgs.unicodeit: define CLI entrypoint
Date: Thu, 12 Sep 2024 12:23:23 +0000
Message-ID: <341370.patch.15d5d9908d06@nixpkgs.nixlore.dev>
In-Reply-To: <341370@nixpkgs.nixlore.dev>
References: <341370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341370/commits/15d5d9908d06fb6d311f3250c224370255a3a5b1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unicodeit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/unicodeit/default.nix b/pkgs/development/python-modules/unicodeit/default.nix
index 09cc3f871875..2b6448c7477f 100644
--- a/pkgs/development/python-modules/unicodeit/default.nix
+++ b/pkgs/development/python-modules/unicodeit/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   patches = [
     (fetchpatch {
       # Defines a CLI entry point, so `setuptools` generates an `unicodeit` executable
-      url = "https://github.com/svenkreiss/unicodeit/pull/79.patch";
+      url = "https://github.com/svenkreiss/unicodeit/pull/79/commits/9f4a4fee5cb62a101075adf3054832cdb1e6a5ad.patch";
       hash = "sha256-mAhmU17K0adEFFAIf7ZeJ/cNohrzrL+sol7gYfWbPGo=";
     })
   ];
