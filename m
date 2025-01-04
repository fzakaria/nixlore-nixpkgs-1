From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] belle-sip: update homepage
Date: Sat, 04 Jan 2025 15:58:32 +0000
Message-ID: <370885.patch.b78f2e31747d@nixpkgs.nixlore.dev>
In-Reply-To: <370885@nixpkgs.nixlore.dev>
References: <370885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370885/commits/b78f2e31747d7c1952c359dcbc9de8542b58f27d
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/belle-sip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/belle-sip/package.nix b/pkgs/by-name/be/belle-sip/package.nix
index dd9d46102dbf..b8b33f175818 100644
--- a/pkgs/by-name/be/belle-sip/package.nix
+++ b/pkgs/by-name/be/belle-sip/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
-    homepage = "https://linphone.org/technical-corner/belle-sip";
+    homepage = "https://gitlab.linphone.org/BC/public/belle-sip";
     description = "Modern library implementing SIP (RFC 3261) transport, transaction and dialog layers. Part of the Linphone project";
     mainProgram = "belle_sip_tester";
     license = licenses.gpl3Plus;
