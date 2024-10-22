From: "Jappie3" <jasper22034@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] cfssl: add meta.mainProgram
Date: Tue, 22 Oct 2024 00:11:59 +0000
Message-ID: <350376.patch.cc59f47fecb1@nixpkgs.nixlore.dev>
In-Reply-To: <350376@nixpkgs.nixlore.dev>
References: <350376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350376/commits/cc59f47fecb1a577c8bd37d6ae0b2bba1f3df0d9
X-GitHub-Login: keatonhasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cfssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/cfssl/default.nix b/pkgs/tools/security/cfssl/default.nix
index cfc608820aaf..df13c004b1a7 100644
--- a/pkgs/tools/security/cfssl/default.nix
+++ b/pkgs/tools/security/cfssl/default.nix
@@ -38,5 +38,6 @@ buildGoModule rec {
     description = "Cloudflare's PKI and TLS toolkit";
     license = licenses.bsd2;
     maintainers = with maintainers; [ mbrgm ];
+    mainProgram = "cfssl";
   };
 }
