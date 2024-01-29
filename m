From: "0nyr" <47721040+0nyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git push --force
Date: Mon, 29 Jan 2024 20:57:41 +0000
Message-ID: <284837.patch.ff90a82665d8@nixpkgs.nixlore.dev>
In-Reply-To: <284837@nixpkgs.nixlore.dev>
References: <284837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284837/commits/ff90a82665d87d88ded5cfc17aa0b40f2b750111
X-GitHub-Login: 0nyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfannots2json/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdfannots2json/package.nix b/pkgs/by-name/pd/pdfannots2json/package.nix
index b22dae023bdb..76409ec940c5 100644
--- a/pkgs/by-name/pd/pdfannots2json/package.nix
+++ b/pkgs/by-name/pd/pdfannots2json/package.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     sha256 = "sha256-qk4OSws/6SevN/Q0lsyxw+fZkm2uy1WwOYYL7CB7QUk=";  # Replace with the correct sha256
   };
 
-  vendorHash = null; 
+  vendorHash = null;
 
   meta = with lib; {
     homepage = "https://github.com/mgmeyers/pdfannots2json";
