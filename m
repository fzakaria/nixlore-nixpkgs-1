From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bankstown-lv2: remove subjective language from description
Date: Tue, 24 Jun 2025 00:51:54 +0000
Message-ID: <419417.patch.5fdc1e9ad6f8@nixpkgs.nixlore.dev>
In-Reply-To: <419417@nixpkgs.nixlore.dev>
References: <419417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419417/commits/5fdc1e9ad6f853635fc7982bf6b5ac6acf9c5d4b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bankstown-lv2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bankstown-lv2/package.nix b/pkgs/by-name/ba/bankstown-lv2/package.nix
index 77f5a8d69ff5..1f097fbaa664 100644
--- a/pkgs/by-name/ba/bankstown-lv2/package.nix
+++ b/pkgs/by-name/ba/bankstown-lv2/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = with lib; {
     homepage = "https://github.com/chadmed/bankstown";
-    description = "Halfway-decent three-stage psychoacoustic bass approximation";
+    description = "Lightweight psychoacoustic bass enhancement plugin";
     license = licenses.mit;
     maintainers = with maintainers; [
       normalcea
