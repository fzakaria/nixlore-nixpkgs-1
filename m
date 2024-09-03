From: "Michael Adler" <michael.adler@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix_workspace: remove myself from maintainer's list
Date: Tue, 03 Sep 2024 09:31:35 +0000
Message-ID: <339215.patch.d37b21abc312@nixpkgs.nixlore.dev>
In-Reply-To: <339215@nixpkgs.nixlore.dev>
References: <339215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339215/commits/d37b21abc312a4375fd3941c5a0b176c37ece61f
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no way to test this anymore (and luckily, I don't have to use
it anymore).
---
 .../applications/networking/remote/citrix-workspace/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 231defdc34c5..18c3da84c3bf 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -238,7 +238,7 @@ stdenv.mkDerivation rec {
     description = "Citrix Workspace";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ] ++ optional (versionOlder version "24") "i686-linux";
-    maintainers = with maintainers; [ michaeladler ];
+    maintainers = [ ];
     inherit homepage;
   };
 }
