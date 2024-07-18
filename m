From: "J" <j@openmesh.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] kexec build process was broken in ff3c8c31e1cd248db8d74f1a01998a401f088823
Date: Thu, 18 Jul 2024 06:29:29 +0000
Message-ID: <328103.patch.e5063e114af5@nixpkgs.nixlore.dev>
In-Reply-To: <328103@nixpkgs.nixlore.dev>
References: <328103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328103/commits/e5063e114af5038cd243424c5016400df8fd3382
X-GitHub-Login: dowdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 systems/kexec.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/systems/kexec.nix b/systems/kexec.nix
index d295430d7ef1..26ad6b1e0ed5 100644
--- a/systems/kexec.nix
+++ b/systems/kexec.nix
@@ -30,7 +30,7 @@ let
           nyancat
         ];
       };
-      kexec = {
+      netboot = {
         squashfsCompression = "gzip -Xcompression-level 1";
       };
       networking = {
