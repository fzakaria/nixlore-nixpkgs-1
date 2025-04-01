From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] eclipses: add self as maintainer
Date: Tue, 01 Apr 2025 17:52:19 +0000
Message-ID: <395242.patch.9c24350f0736@nixpkgs.nixlore.dev>
In-Reply-To: <395242@nixpkgs.nixlore.dev>
References: <395242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395242/commits/9c24350f073616e3959e44c1b9b6ff05b8b46cc0
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/build-eclipse.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index de6f6f01d8c0..829ab15e622c 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -120,6 +120,7 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    maintainers = [ lib.maintainers.jerith666 ];
   };
 
 }
