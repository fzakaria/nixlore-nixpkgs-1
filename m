From: "Philipp Joram" <nixpkgs@phijor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gittyup: add fliegendewurst and phijor as maintainers
Date: Wed, 08 Jan 2025 12:53:04 +0000
Message-ID: <372123.patch.4d920907ce66@nixpkgs.nixlore.dev>
In-Reply-To: <372123@nixpkgs.nixlore.dev>
References: <372123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372123/commits/4d920907ce66abbc18a9f5545896ddbd0304ec4f
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/gittyup/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
index 47bf9a8cd2a2..cfe26c2de044 100644
--- a/pkgs/applications/version-management/gittyup/default.nix
+++ b/pkgs/applications/version-management/gittyup/default.nix
@@ -88,7 +88,10 @@ stdenv.mkDerivation rec {
     description = "Graphical Git client designed to help you understand and manage your source code history";
     homepage = "https://murmele.github.io/Gittyup";
     license = with licenses; [ mit ];
-    maintainers = [ ];
+    maintainers = with maintainers; [
+      fliegendewurst
+      phijor
+    ];
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
