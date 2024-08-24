From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nasm: set mainProgram
Date: Sat, 24 Aug 2024 13:11:13 +0000
Message-ID: <337010.patch.cb7ff9d9e3f9@nixpkgs.nixlore.dev>
In-Reply-To: <337010@nixpkgs.nixlore.dev>
References: <337010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337010/commits/cb7ff9d9e3f9ae95189f7e9462fb9501b1e1d566
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nasm/package.nix b/pkgs/by-name/na/nasm/package.nix
index bfc8231f1926..03b359c9c9a7 100644
--- a/pkgs/by-name/na/nasm/package.nix
+++ b/pkgs/by-name/na/nasm/package.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       pSub
     ];
+    mainProgram = "nasm";
     license = licenses.bsd2;
   };
 }
