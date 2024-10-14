From: "Christian Ostergaard" <christian.ostergaard@sinch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated sha on v2.0.1
Date: Mon, 14 Oct 2024 05:33:04 +0000
Message-ID: <348443.patch.ea51ad3c7685@nixpkgs.nixlore.dev>
In-Reply-To: <348443@nixpkgs.nixlore.dev>
References: <348443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348443/commits/ea51ad3c7685ff5cd580f0e083507a1df97da541
X-GitHub-Login: hotblack74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microsoft-identity-broker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
index 2866d38da4cd..3d467d2155da 100644
--- a/pkgs/by-name/mi/microsoft-identity-broker/package.nix
+++ b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/microsoft-identity-broker/microsoft-identity-broker_${version}_amd64.deb";
-    hash = "sha256-O9zbImSWMrRsaOozj5PsCRvQ3UsaJzLfoTohmLZvLkM=";
+    hash = "sha256-I4Q6ucT6ps8/QGiQTNbMXcKxq6UMcuwJ0Prcqvov56M=";
   };
 
   nativeBuildInputs = [ dpkg makeWrapper openjdk11 zip ];
