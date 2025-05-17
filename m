From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] axmldec: mark as broken
Date: Sat, 17 May 2025 14:21:59 +0000
Message-ID: <407987.patch.5f4e6b02dca6@nixpkgs.nixlore.dev>
In-Reply-To: <407987@nixpkgs.nixlore.dev>
References: <407987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407987/commits/5f4e6b02dca69528da267f8cb39582409c3979e1
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ax/axmldec/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ax/axmldec/package.nix b/pkgs/by-name/ax/axmldec/package.nix
index 7d8fba5a6d0d..e4bec7216558 100644
--- a/pkgs/by-name/ax/axmldec/package.nix
+++ b/pkgs/by-name/ax/axmldec/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
+    broken = true;
     description = "Stand-alone binary AndroidManifest.xml decoder";
     longDescription = ''
       This tool accepts either a binary or a text XML file and prints the
