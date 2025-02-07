From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:27 +0000
Message-ID: <380024.patch.0d009c4e7ae1@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/0d009c4e7ae101b45601b66fd6538e7b06e4df93
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
index ca9a3eb8d4d9..99b1b7b19f22 100644
--- a/pkgs/by-name/il/ilia/package.nix
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -63,6 +63,6 @@ stdenv.mkDerivation {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sandptel ];
     mainProgram = "ilia";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.linux;
   };
 }
