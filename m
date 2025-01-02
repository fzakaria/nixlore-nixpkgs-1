From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mattermost-desktop: add liff as a maintainer
Date: Thu, 02 Jan 2025 12:02:52 +0000
Message-ID: <370210.patch.a8ecc65908db@nixpkgs.nixlore.dev>
In-Reply-To: <370210@nixpkgs.nixlore.dev>
References: <370210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370210/commits/a8ecc65908dbd20759ea682d5013fc631039f6a6
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mattermost-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mattermost-desktop/package.nix b/pkgs/by-name/ma/mattermost-desktop/package.nix
index 2197db81bf2f..f2f913962512 100644
--- a/pkgs/by-name/ma/mattermost-desktop/package.nix
+++ b/pkgs/by-name/ma/mattermost-desktop/package.nix
@@ -71,6 +71,9 @@ stdenv.mkDerivation {
       "x86_64-linux"
       "aarch64-linux"
     ];
-    maintainers = [ maintainers.joko ];
+    maintainers = with lib.maintainers; [
+      joko
+      liff
+    ];
   };
 }
