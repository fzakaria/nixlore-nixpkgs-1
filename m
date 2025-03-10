From: "joyfulcat" <matyias13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] ran nixfmt pkgs/by-name/wa/waterfox/default.nix in nix-shell
Date: Mon, 10 Mar 2025 13:07:50 +0000
Message-ID: <388679.patch.9d12b0280a02@nixpkgs.nixlore.dev>
In-Reply-To: <388679@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679/commits/9d12b0280a02ca07ffc2c23648b0f02b86283aa0
X-GitHub-Login: joyfulcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waterfox/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waterfox/default.nix b/pkgs/by-name/wa/waterfox/default.nix
index d1c8f6d352a3..e4b8988a215f 100644
--- a/pkgs/by-name/wa/waterfox/default.nix
+++ b/pkgs/by-name/wa/waterfox/default.nix
@@ -202,10 +202,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.waterfox.net/";
     license = lib.licenses.mpl20;
     platforms = [ "x86_64-linux" ];
-    maintainers =
-      with lib.maintainers;
-      [
-        # your name here
-      ];
+    maintainers = with lib.maintainers; [
+      # your name here
+    ];
   };
 })
