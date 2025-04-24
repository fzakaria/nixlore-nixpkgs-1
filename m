From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] concord: 2.3.0 -> 2.4.0
Date: Thu, 24 Apr 2025 00:45:15 +0000
Message-ID: <401279.patch.469f550b9cf5@nixpkgs.nixlore.dev>
In-Reply-To: <401279@nixpkgs.nixlore.dev>
References: <401279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401279/commits/469f550b9cf5dd57a447284174b4831bde7da16d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/concord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/concord/package.nix b/pkgs/by-name/co/concord/package.nix
index b2e1659f5c9b..51d8ff85adfe 100644
--- a/pkgs/by-name/co/concord/package.nix
+++ b/pkgs/by-name/co/concord/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "concord";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "Cogmasters";
     repo = "concord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yTFGRnhDzxU+dPeZbCWlm52gsmEgD2el+46c8XQBQng=";
+    hash = "sha256-Ak1eOLwmz3XkWpRrzgf0ayzb8Q9B6uWXfkhrdBLA2Uw=";
   };
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
