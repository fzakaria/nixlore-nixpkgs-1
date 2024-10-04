From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] zoom: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:01 +0000
Message-ID: <346488.patch.74e6106bb9a6@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/74e6106bb9a68f95d989e981a181ba49be33d9ee
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoom-us/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 901659b0e77b..e7a79ac3f760 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -200,6 +200,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://zoom.us/";
+    changelog = "https://support.zoom.com/hc/en/article?id=zm_kb&sysparm_article=KB0061222";
     description = "zoom.us video conferencing application";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
