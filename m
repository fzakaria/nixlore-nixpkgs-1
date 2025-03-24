From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xpra: use pulseaudioFull because of a missing pulseaudio plugin
Date: Mon, 24 Mar 2025 02:39:17 +0000
Message-ID: <392598.patch.6cac98e3d37a@nixpkgs.nixlore.dev>
In-Reply-To: <392598@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598/commits/6cac98e3d37a7f8a75869e7a7d87ff8702ac437d
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/tools/X11/xpra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 4cd97ddae6c4..3f2ab18d5fc4 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -29,7 +29,7 @@
   pam,
   pandoc,
   pango,
-  pulseaudio,
+  pulseaudioFull,
   python3,
   stdenv,
   util-linux,
@@ -247,7 +247,7 @@ buildPythonApplication rec {
             xauth
             which
             util-linux
-            pulseaudio
+            pulseaudioFull
           ]
         }
     ''
