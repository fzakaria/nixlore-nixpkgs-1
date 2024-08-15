From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glider: 0.16.3 -> 0.16.4
Date: Thu, 15 Aug 2024 01:10:55 +0000
Message-ID: <334736.patch.5d09f6ef7f2e@nixpkgs.nixlore.dev>
In-Reply-To: <334736@nixpkgs.nixlore.dev>
References: <334736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334736/commits/5d09f6ef7f2e73caffd83bd88f9b13987338952d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/glider/package.nix b/pkgs/by-name/gl/glider/package.nix
index 55304ada4c98..67eecb21c7b8 100644
--- a/pkgs/by-name/gl/glider/package.nix
+++ b/pkgs/by-name/gl/glider/package.nix
@@ -4,16 +4,16 @@
 }:
 buildGoModule rec {
   pname = "glider";
-  version = "0.16.3";
+  version = "0.16.4";
 
   src = fetchFromGitHub {
     owner = "nadoo";
     repo = "glider";
     rev = "v${version}";
-    hash = "sha256-nM6jKFqyaxZbn0wyEt0xy9uTu9JyLRfGTNsGPTQOXQw=";
+    hash = "sha256-LrIHdI1/55llENjDgFJxh2KKsJf/tLT3P9L9jhLhfS0=";
   };
 
-  vendorHash = "sha256-PGIBBop/waZDeQvW7iSi/AzLye/4t7nNXjX8zJsS2eo=";
+  vendorHash = "sha256-v/HJUah+QC34hcf9y5yRSFO8OTkqD2wzdOH/wIXrKoA=";
 
   ldflags = [
     "-s"
