From: "Kasper" <ofek4430@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix zygote could not fork error
Date: Sat, 07 Dec 2024 11:26:32 +0000
Message-ID: <362774.patch.93c777ee940f@nixpkgs.nixlore.dev>
In-Reply-To: <362774@nixpkgs.nixlore.dev>
References: <362774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362774/commits/93c777ee940fe2a8b905ef6d7e86d8fc1864a39b
X-GitHub-Login: Kasper24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-wallpaperengine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 0fb3165c1eeb..4edd2db455e1 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -51,6 +51,7 @@
   cups,
   libxshmfence,
   udev,
+  systemd,
   libdecor,
   autoPatchelfHook,
   makeWrapper,
@@ -83,6 +84,7 @@ let
     cups
     libxshmfence
     udev
+    systemd
   ];
   buildType = "Release";
   platform =
