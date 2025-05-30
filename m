From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] podman-desktop: use electron.meta.platforms
Date: Fri, 30 May 2025 10:46:25 +0000
Message-ID: <412303.patch.06ec90dc0df4@nixpkgs.nixlore.dev>
In-Reply-To: <412303@nixpkgs.nixlore.dev>
References: <412303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412303/commits/06ec90dc0df4f2a06a83df06a60de75cd3a999ac
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index c2f164fa2855..4bcaa6831fd8 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       booxter
       panda2134
     ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    platforms = electron.meta.platforms ++ lib.platforms.darwin;
     mainProgram = "podman-desktop";
   };
 })
