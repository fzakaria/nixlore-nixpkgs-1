From: "miranda" <miranda@pulusound.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpd: add libao output
Date: Thu, 13 Feb 2025 01:54:28 +0000
Message-ID: <381626.patch.aea76f1e29b8@nixpkgs.nixlore.dev>
In-Reply-To: <381626@nixpkgs.nixlore.dev>
References: <381626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381626/commits/aea76f1e29b8f1b47547c27dfd29fe6d1751854d
X-GitHub-Login: ahihi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 3ec05f243fa9..e16dbd43fc14 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -38,6 +38,7 @@
   soxr,
   # Outputs
   alsa-lib,
+  libao,
   libjack2,
   libpulseaudio,
   libshout,
@@ -112,6 +113,7 @@ let
     soxr = [ soxr ];
     # Output plugins
     alsa = [ alsa-lib ];
+    ao = [ libao ];
     jack = [ libjack2 ];
     pipewire = [ pipewire ];
     pulse = [ libpulseaudio ];
