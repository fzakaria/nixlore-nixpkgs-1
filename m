From: "Pim Kunis" <pim@kunis.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: add pizzapim to maintainers
Date: Tue, 31 Dec 2024 13:06:42 +0000
Message-ID: <369661.patch.ea0737c3e7be@nixpkgs.nixlore.dev>
In-Reply-To: <369661@nixpkgs.nixlore.dev>
References: <369661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369661/commits/ea0737c3e7beba4924e4209c1998679055f31c85
X-GitHub-Login: pizzapim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/prowlarr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/prowlarr/default.nix b/pkgs/servers/prowlarr/default.nix
index b248f7749160..2439ee91e2cb 100644
--- a/pkgs/servers/prowlarr/default.nix
+++ b/pkgs/servers/prowlarr/default.nix
@@ -62,7 +62,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://wiki.servarr.com/prowlarr";
     changelog = "https://github.com/Prowlarr/Prowlarr/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ pizzapim ];
     mainProgram = "Prowlarr";
     platforms = [
       "aarch64-darwin"
