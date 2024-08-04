From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cbor-diag: add amesgen as maintainer
Date: Sun, 04 Aug 2024 13:16:59 +0000
Message-ID: <332241.patch.9f937f3f985c@nixpkgs.nixlore.dev>
In-Reply-To: <332241@nixpkgs.nixlore.dev>
References: <332241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332241/commits/9f937f3f985c4c8c0e8adbf6256c40d912e41706
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/cbor-diag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/cbor-diag/default.nix b/pkgs/development/tools/cbor-diag/default.nix
index 8fe846cef823..d0fb1a2cffa1 100644
--- a/pkgs/development/tools/cbor-diag/default.nix
+++ b/pkgs/development/tools/cbor-diag/default.nix
@@ -29,7 +29,7 @@ bundlerApp {
     description = "CBOR diagnostic utilities";
     homepage    = "https://github.com/cabo/cbor-diag";
     license     = with licenses; asl20;
-    maintainers = with maintainers; [ fdns nicknovitski ];
+    maintainers = with maintainers; [ fdns nicknovitski amesgen ];
     platforms   = platforms.unix;
   };
 }
