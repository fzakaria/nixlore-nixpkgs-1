From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linux-wifi-hotspot: add johnrtitor as maintainer
Date: Fri, 02 Aug 2024 07:23:10 +0000
Message-ID: <331704.patch.a0f9d3e70915@nixpkgs.nixlore.dev>
In-Reply-To: <331704@nixpkgs.nixlore.dev>
References: <331704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331704/commits/a0f9d3e709152fdf5f1d83323f300fc2ee446853
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wifi-hotspot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/linux-wifi-hotspot/package.nix b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
index 0251dbaaf8ea..d4e1d9f74725 100644
--- a/pkgs/by-name/li/linux-wifi-hotspot/package.nix
+++ b/pkgs/by-name/li/linux-wifi-hotspot/package.nix
@@ -98,7 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Feature-rich wifi hotspot creator for Linux which provides both GUI and command-line interface";
     homepage = "https://github.com/lakinduakash/linux-wifi-hotspot";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ onny ];
+    maintainers = with maintainers; [
+      johnrtitor
+      onny
+    ];
     platforms = platforms.unix;
   };
 
