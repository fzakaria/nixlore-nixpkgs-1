From: "michaelBelsanti" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appimageTools: add libmpg123 to the environment
Date: Fri, 11 Oct 2024 00:47:31 +0000
Message-ID: <347824.patch.3f6d80d322dd@nixpkgs.nixlore.dev>
In-Reply-To: <347824@nixpkgs.nixlore.dev>
References: <347824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347824/commits/3f6d80d322dd00052ccff6f4073779e74c6e2ba0
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/appimage/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index a6b08042db99..6eca2251de8a 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -207,6 +207,7 @@ rec {
       pipewire # immersed-vr wayland support
 
       libsecret # For bitwarden
+      libmpg123 # Slippi launcher
     ];
   };
 }
