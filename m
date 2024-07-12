From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] spotifyd: enable `withKeyring` by default
Date: Fri, 12 Jul 2024 22:31:44 +0000
Message-ID: <326670.patch.b0df3a330f78@nixpkgs.nixlore.dev>
In-Reply-To: <326670@nixpkgs.nixlore.dev>
References: <326670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326670/commits/b0df3a330f781f791d33318bc9773b4f29fd6152
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a standard feature described in documentation and very useful in
configuring spotify declaratively without leaking secrets
---
 pkgs/by-name/sp/spotifyd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotifyd/package.nix b/pkgs/by-name/sp/spotifyd/package.nix
index e1393e447d2a..83240137a064 100644
--- a/pkgs/by-name/sp/spotifyd/package.nix
+++ b/pkgs/by-name/sp/spotifyd/package.nix
@@ -15,7 +15,7 @@
   withPortAudio ? stdenv.isDarwin,
   portaudio,
   withMpris ? stdenv.isLinux,
-  withKeyring ? false,
+  withKeyring ? true,
   dbus,
   nix-update-script,
   testers,
