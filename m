From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslogng: remove unused pcre
Date: Tue, 11 Mar 2025 21:24:14 +0000
Message-ID: <389095.patch.82abccd83d78@nixpkgs.nixlore.dev>
In-Reply-To: <389095@nixpkgs.nixlore.dev>
References: <389095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389095/commits/82abccd83d7864c7615fd7275b03e17d4b899465
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing seem to use it.
---
 pkgs/by-name/sy/syslogng/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sy/syslogng/package.nix b/pkgs/by-name/sy/syslogng/package.nix
index 055b5a2b9062..5618b841d3e0 100644
--- a/pkgs/by-name/sy/syslogng/package.nix
+++ b/pkgs/by-name/sy/syslogng/package.nix
@@ -19,7 +19,6 @@
   python3,
   riemann_c_client,
   protobufc,
-  pcre,
   paho-mqtt-c,
   python3Packages,
   libnet,
@@ -99,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
       systemd
       riemann_c_client
       protobufc
-      pcre
       libnet
       json_c
       libuuid
