From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/by-name/me/mediasynclite/package.nix
Date: Sun, 10 Mar 2024 12:32:55 +0000
Message-ID: <294716.patch.df2ce7d0b65b@nixpkgs.nixlore.dev>
In-Reply-To: <294716@nixpkgs.nixlore.dev>
References: <294716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294716/commits/df2ce7d0b65b9adba3e8bc2655269029eff3a6f8
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediasynclite/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mediasynclite/package.nix b/pkgs/by-name/me/mediasynclite/package.nix
index 8496fda65e53..8d2725997b0c 100644
--- a/pkgs/by-name/me/mediasynclite/package.nix
+++ b/pkgs/by-name/me/mediasynclite/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     owner = "iBroadcastMediaServices";
     repo = "MediaSyncLiteLinux";
     rev = version;
-    hash = "sha256-mS2e6zZutSEAr5gCS58t0Nzg8dCJgn/yoFMmbgnIM2I=";
+    hash = "sha256-ToSkR6tPJMBCcj1NUBAywKjCAPlpmh+ngIopFrT2PIA=";
   };
 
   buildInputs = [
