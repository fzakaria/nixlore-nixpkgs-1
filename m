From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dbus-broker: generate manuals
Date: Sun, 08 Dec 2024 07:15:18 +0000
Message-ID: <363103.patch.c837867647ad@nixpkgs.nixlore.dev>
In-Reply-To: <363103@nixpkgs.nixlore.dev>
References: <363103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363103/commits/c837867647ad743c0b21671e3f60717997aa8d25
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbus-broker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/db/dbus-broker/package.nix b/pkgs/by-name/db/dbus-broker/package.nix
index 9414f4fb33fe..a104502a4ac1 100644
--- a/pkgs/by-name/db/dbus-broker/package.nix
+++ b/pkgs/by-name/db/dbus-broker/package.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     # error when using a kernel that's too old
     "-D=linux-4-17=true"
     "-D=system-console-users=gdm,sddm,lightdm"
+    "-D=docs=true"
   ];
 
   PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
