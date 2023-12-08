From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] darwin."10.13.6".Libsystem: Adopt
Date: Fri, 08 Dec 2023 22:34:06 +0000
Message-ID: <273017.patch.d6adaadc1f24@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/d6adaadc1f24853408a81668f055e4947fa6b25b
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/Libsystem/10.13.6.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/10.13.6.nix
index 80cd648b97fd..bf9888d2288a 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/10.13.6.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/10.13.6.nix
@@ -179,7 +179,7 @@ appleDerivation' stdenv {
 
   meta = with lib; {
     description = "The Mac OS libc/libSystem (tapi library with pure headers)";
-    maintainers = with maintainers; [ copumpkin gridaphobe ];
+    maintainers = with maintainers; [ copumpkin gridaphobe toonn ];
     platforms   = platforms.darwin;
     license     = licenses.apsl20;
   };
