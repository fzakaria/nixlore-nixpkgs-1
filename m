From: "syvb" <me@iter.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsForQt515.audiotube: depend on kpurpose
Date: Sun, 10 Dec 2023 03:27:20 +0000
Message-ID: <273263.patch.7fbc26ac84f9@nixpkgs.nixlore.dev>
In-Reply-To: <273263@nixpkgs.nixlore.dev>
References: <273263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273263/commits/7fbc26ac84f9045241052ac7b675f2f821fe8bc5
X-GitHub-Login: syvb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audiotube depends on Purpose, and fails to launch if it is unavailable.
Fixes that by adding `kpurpose` as a build dependency.

Closes #228179.
---
 pkgs/applications/kde/audiotube.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/kde/audiotube.nix b/pkgs/applications/kde/audiotube.nix
index ca36d51ac3c9..9ba9745c6b4f 100644
--- a/pkgs/applications/kde/audiotube.nix
+++ b/pkgs/applications/kde/audiotube.nix
@@ -11,6 +11,7 @@
 , ki18n
 , kirigami2
 , kirigami-addons
+, kpurpose
 , qcoro
 , qtimageformats
 , qtmultimedia
@@ -35,6 +36,7 @@ mkDerivation rec {
     ki18n
     kirigami2
     kirigami-addons
+    kpurpose
     qcoro
     qtimageformats
     qtmultimedia
