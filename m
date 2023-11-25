From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] DisnixWebService: add meta.{changelog,homepage}
Date: Sat, 25 Nov 2023 12:39:25 +0000
Message-ID: <269878.patch.ebec387be0bc@nixpkgs.nixlore.dev>
In-Reply-To: <269878@nixpkgs.nixlore.dev>
References: <269878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269878/commits/ebec387be0bcc98fb5359ddf66a52f974c8aff47
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77586e5cf6bebebb85ae70a13b8d2f5fa67e3bb3)
---
 .../package-management/disnix/DisnixWebService/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
index c474cb7212d5..461c0cacc06a 100644
--- a/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
+++ b/pkgs/tools/package-management/disnix/DisnixWebService/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A SOAP interface and client for Disnix";
+    homepage = "https://github.com/svanderburg/DisnixWebService";
+    changelog = "https://github.com/svanderburg/DisnixWebService/blob/DisnixWebService-${version}/NEWS.txt";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sander ];
     platforms = lib.platforms.linux;
