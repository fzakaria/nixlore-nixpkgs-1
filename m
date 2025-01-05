From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] paulstretch: update homepage
Date: Sun, 05 Jan 2025 18:12:04 +0000
Message-ID: <371209.patch.cec9f3032be7@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/cec9f3032be7547b18ea43fd16882691ffb6782f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paulstretch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paulstretch/package.nix b/pkgs/by-name/pa/paulstretch/package.nix
index 18648c5e5f30..756b2e99d73a 100644
--- a/pkgs/by-name/pa/paulstretch/package.nix
+++ b/pkgs/by-name/pa/paulstretch/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
       special effects by "spectral smoothing" the sounds.
       It can transform any sound/music to a texture.
     '';
-    homepage = "https://hypermammut.sourceforge.net/paulstretch/";
+    homepage = "https://github.com/paulnasca/paulstretch_cpp/";
     platforms = platforms.linux;
     license = licenses.gpl2;
     mainProgram = "paulstretch";
