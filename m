From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/40] darwin."10.13.6".CommonCrypto: Adopt
Date: Fri, 08 Dec 2023 22:33:45 +0000
Message-ID: <273017.patch.68b7cf90ba74@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/68b7cf90ba740273b898081292911b0959f1dfc9
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/CommonCrypto/10.13.6.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix
index 91ba0ed2aaa6..56d15e37cb39 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/CommonCrypto/10.13.6.nix
@@ -36,7 +36,7 @@ appleDerivation' stdenvNoCC {
   '';
 
   meta = with lib; {
-    maintainers = with maintainers; [ copumpkin ];
+    maintainers = with maintainers; [ copumpkin toonn ];
     platforms   = platforms.darwin;
     license     = licenses.apsl20;
   };
