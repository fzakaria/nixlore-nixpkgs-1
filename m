From: "Solomon Victorino" <git@solomonvictorino.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liboqs: 0.12.0 -> 0.13.0
Date: Thu, 17 Apr 2025 17:07:19 +0000
Message-ID: <399521.patch.b2226075e764@nixpkgs.nixlore.dev>
In-Reply-To: <399521@nixpkgs.nixlore.dev>
References: <399521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399521/commits/b2226075e76472d2c45113165a754f52f2703ff7
X-GitHub-Login: sgvictorino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboqs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/liboqs/package.nix b/pkgs/by-name/li/liboqs/package.nix
index 09722df40864..75c10c8e5bee 100644
--- a/pkgs/by-name/li/liboqs/package.nix
+++ b/pkgs/by-name/li/liboqs/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "liboqs";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "open-quantum-safe";
     repo = "liboqs";
     rev = finalAttrs.version;
-    hash = "sha256-ngjN1JdmnvMn+UXJeCiBwF1Uf7kTOjHVBL99xzoZVFY=";
+    hash = "sha256-E3wOiWeQSgWzzu4zoYfLV1kGV3jsFE+XEnUezWSqkcA=";
   };
 
   patches = [
