From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontforge: set `meta.mainProgram`
Date: Fri, 17 May 2024 14:08:58 +0000
Message-ID: <312448.patch.b4c363effdc1@nixpkgs.nixlore.dev>
In-Reply-To: <312448@nixpkgs.nixlore.dev>
References: <312448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312448/commits/b4c363effdc1ed3327d66dfb67e91da09af128eb
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fontforge/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fontforge/default.nix b/pkgs/tools/misc/fontforge/default.nix
index d7a083baaf77..6bf3a6362739 100644
--- a/pkgs/tools/misc/fontforge/default.nix
+++ b/pkgs/tools/misc/fontforge/default.nix
@@ -75,5 +75,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     license = licenses.bsd3;
     maintainers = [ maintainers.erictapen ];
+    mainProgram = "fontforge";
   };
 }
