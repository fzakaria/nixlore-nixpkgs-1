From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pcsctools: add meta.{changelog,mainProgram}
Date: Thu, 07 Dec 2023 19:27:17 +0000
Message-ID: <272745.patch.30008fd748ea@nixpkgs.nixlore.dev>
In-Reply-To: <272745@nixpkgs.nixlore.dev>
References: <272745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272745/commits/30008fd748ea919310cc02818da4523046bc6d83
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsctools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
index 23a5dd20a402..5cda960fabf6 100644
--- a/pkgs/tools/security/pcsctools/default.nix
+++ b/pkgs/tools/security/pcsctools/default.nix
@@ -85,7 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Tools used to test a PC/SC driver, card or reader";
     homepage = "https://pcsc-tools.apdu.fr/";
+    changelog = "https://github.com/LudovicRousseau/pcsc-tools/releases/tag/${finalAttrs.version}";
     license = licenses.gpl2Plus;
+    mainProgram = "pcsc_scan";
     maintainers = with maintainers; [ peterhoeg ];
     platforms = platforms.linux;
   };
