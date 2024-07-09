From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] atlauncher: add missing libraries
Date: Tue, 09 Jul 2024 15:29:15 +0000
Message-ID: <325878.patch.863c65e63df8@nixpkgs.nixlore.dev>
In-Reply-To: <325878@nixpkgs.nixlore.dev>
References: <325878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325878/commits/863c65e63df8b213a6d93199e5ff3a970fb38ba4
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index 7a5dffc16b5d..876b68fa86a1 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -48,6 +48,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           libglvnd
           libpulseaudio
           udev
+          xorg.libX11
+          xorg.libXcursor
           xorg.libXxf86vm
         ]
         ++ lib.optional gamemodeSupport gamemode.lib
