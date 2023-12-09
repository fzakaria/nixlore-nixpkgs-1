From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] decent-sampler: init at 1.9.4
Date: Sat, 09 Dec 2023 03:34:45 +0000
Message-ID: <273058.patch.d1437381f647@nixpkgs.nixlore.dev>
In-Reply-To: <273058@nixpkgs.nixlore.dev>
References: <273058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273058/commits/d1437381f647bc67ccc47c9619f1b540d76c2275
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/decent-sampler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ds/decent-sampler/package.nix b/pkgs/by-name/ds/decent-sampler/package.nix
index 303ca231f299..133ff7c21c98 100644
--- a/pkgs/by-name/ds/decent-sampler/package.nix
+++ b/pkgs/by-name/ds/decent-sampler/package.nix
@@ -34,8 +34,8 @@ buildFHSEnv {
   inherit pname version;
 
   targetPkgs = pkgs: [
-    decent-sampler
     alsa-lib
+    decent-sampler
     freetype
     nghttp2
     xorg.libX11
