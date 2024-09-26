From: "Christian Friedow" <christian.friedow@understand.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mongodb-compass: add libGL dependency to fix running natively in wayland
Date: Thu, 26 Sep 2024 13:44:48 +0000
Message-ID: <344661.patch.3456f324b0a4@nixpkgs.nixlore.dev>
In-Reply-To: <344661@nixpkgs.nixlore.dev>
References: <344661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344661/commits/3456f324b0a448758074ef8a7347c0ad81aee037
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongodb-compass/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index aa91374cc615..62bab311ad55 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -17,6 +17,7 @@
   gtk3,
   lib,
   libdrm,
+  libGL,
   libnotify,
   libsecret,
   libuuid,
@@ -51,6 +52,7 @@ let
     glib
     gtk3
     libdrm
+    libGL
     libnotify
     libsecret
     libuuid
