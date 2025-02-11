From: "soundray" <git@soundray.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlclient: update description to mention Cendio Thinlinc
Date: Tue, 11 Feb 2025 21:44:36 +0000
Message-ID: <381288.patch.13bce6087416@nixpkgs.nixlore.dev>
In-Reply-To: <381288@nixpkgs.nixlore.dev>
References: <381288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381288/commits/13bce608741618b4f4f639043b616327d0b2c3d9
X-GitHub-Login: soundray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlclient/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
index 36bfa0d2e956..757c8814f777 100644
--- a/pkgs/by-name/tl/tlclient/package.nix
+++ b/pkgs/by-name/tl/tlclient/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation (
     };
 
     meta = {
-      description = "Linux remote desktop client built on open source technology";
+      description = "Cendio Thinlinc -- Linux remote desktop client built on open source technology";
       license = {
         fullName = "Cendio End User License Agreement 3.2";
         url = "https://www.cendio.com/thinlinc/docs/legal/eula";
