From: "jk" <joachim.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stretchly: 1.15.1 -> 1.16.0
Date: Wed, 28 Aug 2024 17:24:39 +0000
Message-ID: <337983.patch.f3336bb4221a@nixpkgs.nixlore.dev>
In-Reply-To: <337983@nixpkgs.nixlore.dev>
References: <337983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337983/commits/f3336bb4221a2ab85c5d679f94d8abb32c8dd3a0
X-GitHub-Login: charging1948
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/stretchly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/stretchly/default.nix b/pkgs/applications/misc/stretchly/default.nix
index ab7ae6fff599..da0c49285018 100644
--- a/pkgs/applications/misc/stretchly/default.nix
+++ b/pkgs/applications/misc/stretchly/default.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "stretchly";
-  version = "1.15.1";
+  version = "1.16.0";
 
   src = fetchurl {
     url = "https://github.com/hovancik/stretchly/releases/download/v${finalAttrs.version}/stretchly-${finalAttrs.version}.tar.xz";
-    hash = "sha256-suTH6o7vtUr2DidPXAwqrya5/WukQOFmS/34LaiWDBs=";
+    hash = "sha256-gOMUXGldtZUfqLABJHfbToYe0pcAn8dRWEFxCi/gY9Y=";
   };
 
   icon = fetchurl {
