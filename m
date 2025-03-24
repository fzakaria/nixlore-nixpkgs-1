From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xpra: systemd support
Date: Mon, 24 Mar 2025 02:39:15 +0000
Message-ID: <392598.patch.4c429296c30c@nixpkgs.nixlore.dev>
In-Reply-To: <392598@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598/commits/4c429296c30cd3bf97a41a58a00dfebb2b2ee168
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/tools/X11/xpra/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 733d342bd0fb..54dcbb717f9e 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -22,6 +22,7 @@
   librsvg,
   libvpx,
   libwebp,
+  systemd,
   lz4,
   nv-codec-headers-10,
   nvidia_x11 ? null,
@@ -167,6 +168,7 @@ buildPythonApplication rec {
       openh264
       libyuv
       xxHash
+      systemd
     ]
     ++ lib.optional withNvenc [
       nvencHeaders
