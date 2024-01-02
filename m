From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/office/paperless-ngx/default.nix
Date: Tue, 02 Jan 2024 23:39:59 +0000
Message-ID: <278377.patch.2ba9de053a21@nixpkgs.nixlore.dev>
In-Reply-To: <278377@nixpkgs.nixlore.dev>
References: <278377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278377/commits/2ba9de053a21865ece09acfc8e66506ac7fd840b
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperless-ngx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index bed241b75b6f..1bbcbc6a4122 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -65,8 +65,8 @@ let
 
     buildInputs = [
       pango
-      giflib
     ] ++ lib.optionals stdenv.isDarwin [
+      giflib
       darwin.apple_sdk.frameworks.CoreText
     ];
 
