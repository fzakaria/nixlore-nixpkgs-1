From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugo: 0.139.3 -> 0.140.0
Date: Thu, 19 Dec 2024 04:09:27 +0000
Message-ID: <366419.patch.cdebce0ec866@nixpkgs.nixlore.dev>
In-Reply-To: <366419@nixpkgs.nixlore.dev>
References: <366419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366419/commits/cdebce0ec866bb6a50cde7f018d68834a4c69441
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hugo/package.nix b/pkgs/by-name/hu/hugo/package.nix
index 605d9ada6934..f34f61aa56ce 100644
--- a/pkgs/by-name/hu/hugo/package.nix
+++ b/pkgs/by-name/hu/hugo/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "hugo";
-  version = "0.139.3";
+  version = "0.140.0";
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "hugo";
     rev = "refs/tags/v${version}";
-    hash = "sha256-bUqLVM1jQ6LVsnDIP2NanmmEFe3mDUt446kH9I0aZQI=";
+    hash = "sha256-/eKT1U+wKDwhnkXtu9x4tZCIhYCvq8PMv0W4ddf3Y0U=";
   };
 
-  vendorHash = "sha256-LwXrCYGlWe6dOdPTh3YKhJDUID6e+OUOfDYtYxYnx/Y=";
+  vendorHash = "sha256-VQHsbPLkWI1eYDSbNKLZAx83SSVMsfLeF5t7mHJlWVA=";
 
   checkFlags = [
     # Workaround for "failed to load modules"
