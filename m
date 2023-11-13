From: "Lucas Hazel" <lucas@hazel.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update tophat_at_fflewddur.github.io.patch
Date: Mon, 13 Nov 2023 07:37:35 +0000
Message-ID: <267160.patch.a34b8fa6889d@nixpkgs.nixlore.dev>
In-Reply-To: <267160@nixpkgs.nixlore.dev>
References: <267160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267160/commits/a34b8fa6889df414124edbf08e9f1835d52098d5
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix patch paths
---
 .../tophat_at_fflewddur.github.io.patch                       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
index 9556fc982a69..d6b07c248bb2 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
@@ -1,7 +1,7 @@
 diff --git a/extension.js b/extension.js
 index 400a4cd..25b4456 100644
---- a/tophat@fflewddur.github.io/extension.js
-+++ b/tophat@fflewddur.github.io/extension.js
+--- a/extension.js
++++ b/extension.js
 @@ -20,6 +20,8 @@
  
  /* exported init, enable, disable */
