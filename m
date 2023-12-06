From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pcsclite: add meta.{changelog,mainProgram}
Date: Wed, 06 Dec 2023 18:24:50 +0000
Message-ID: <272529.patch.56603eb6ae5a@nixpkgs.nixlore.dev>
In-Reply-To: <272529@nixpkgs.nixlore.dev>
References: <272529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272529/commits/56603eb6ae5af788797d184383473579d5d72ab2
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 158c1722c73b..08a4b5b08d02 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -77,7 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "Middleware to access a smart card using SCard API (PC/SC)";
     homepage = "https://pcsclite.apdu.fr/";
+    changelog = "https://salsa.debian.org/rousseau/PCSC/-/blob/${finalAttrs.version}/ChangeLog";
     license = licenses.bsd3;
+    mainProgram = "pcscd";
     maintainers = [ maintainers.anthonyroussel ];
     platforms = with platforms; unix;
   };
