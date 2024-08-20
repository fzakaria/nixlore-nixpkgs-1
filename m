From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 111.0.5168.61 -> 113.0.5230.47
Date: Tue, 20 Aug 2024 21:12:07 +0000
Message-ID: <336163.patch.ea0225eebfa7@nixpkgs.nixlore.dev>
In-Reply-To: <336163@nixpkgs.nixlore.dev>
References: <336163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336163/commits/ea0225eebfa7df6f66061bcd8c71d9ed4a2b608a
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It bumps the underlying Chromium version from 125.0.6422.143 to 127.0.6533.120.
It is still vulnerable to publicly known vulnerabilities but I'm
guessing it is still an improvement...

Changelog:
https://blogs.opera.com/desktop/changelog-for-112/
https://blogs.opera.com/desktop/changelog-for-113/
---
 pkgs/applications/networking/browsers/opera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index 36327e521994..429923f6268a 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "111.0.5168.61";
+  version = "113.0.5230.47";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-O2QqosmhhFk6KfiAdlpDYOsZUqGhvtwzYFi2I90Hemo=";
+    hash = "sha256-0RQTcROUv85yE6ceLkyF09/++WrvK828h5hoN1QYpCE=";
   };
 
   unpackPhase = "dpkg-deb -x $src .";
