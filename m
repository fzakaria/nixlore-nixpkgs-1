From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] afpfs-ng: mark as broken
Date: Sat, 17 May 2025 13:46:48 +0000
Message-ID: <407971.patch.52cc1868e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <407971@nixpkgs.nixlore.dev>
References: <407971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407971/commits/52cc1868e5fe16881b4cb95e7fa4d40785b3ca2e
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afpfs-ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/af/afpfs-ng/package.nix b/pkgs/by-name/af/afpfs-ng/package.nix
index 75199dda96e9..bcf993d592df 100644
--- a/pkgs/by-name/af/afpfs-ng/package.nix
+++ b/pkgs/by-name/af/afpfs-ng/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation {
   ];
 
   meta = with lib; {
+    broken = true;
     homepage = "https://github.com/simonvetter/afpfs-ng";
     description = "Client implementation of the Apple Filing Protocol";
     license = licenses.gpl2Only;
