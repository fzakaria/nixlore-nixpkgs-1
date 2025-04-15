From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pantheon.wingpanel-indicator-datetime: Drop unused libsoup2
Date: Tue, 15 Apr 2025 13:06:42 +0000
Message-ID: <398856.patch.b98bc466f8c2@nixpkgs.nixlore.dev>
In-Reply-To: <398856@nixpkgs.nixlore.dev>
References: <398856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398856/commits/b98bc466f8c2ee6ee128a1bd3c105a4b924b41aa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It used to be there because e-d-s previously did not
propagate libsoup2, but now e-d-s propagates libsoup3.
---
 .../pantheon/desktop/wingpanel-indicators/datetime/default.nix  | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
index dc8d244b1c6a..afbf08cf401a 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
@@ -16,7 +16,6 @@
   libgee,
   libhandy,
   libxml2,
-  libsoup_2_4,
   elementary-calendar,
 }:
 
@@ -52,7 +51,6 @@ stdenv.mkDerivation rec {
     libgee
     libhandy
     libical
-    libsoup_2_4
     wingpanel
   ];
 
