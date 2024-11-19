From: "euxane" <euxane.trangirard@euxane.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enscript: add meta.mainProgram
Date: Tue, 19 Nov 2024 08:16:16 +0000
Message-ID: <357189.patch.27df1baaf14b@nixpkgs.nixlore.dev>
In-Reply-To: <357189@nixpkgs.nixlore.dev>
References: <357189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357189/commits/27df1baaf14b8a0240b6c3df02074115342a4d8f
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enscript/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/enscript/package.nix b/pkgs/by-name/en/enscript/package.nix
index e0bf73af04d8..5908b9fd529a 100644
--- a/pkgs/by-name/en/enscript/package.nix
+++ b/pkgs/by-name/en/enscript/package.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation rec {
 
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "enscript";
   };
 }
