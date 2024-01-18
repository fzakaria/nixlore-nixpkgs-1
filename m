From: "Aaron Honeycutt" <aaronhoneycutt@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cosmic-term: add nyanbinary to maintainers
Date: Thu, 18 Jan 2024 20:36:40 +0000
Message-ID: <281864.patch.a4758c20dcf3@nixpkgs.nixlore.dev>
In-Reply-To: <281864@nixpkgs.nixlore.dev>
References: <281864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281864/commits/a4758c20dcf391add5a8f4c370a1d3021818f120
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-term/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-term/package.nix b/pkgs/by-name/co/cosmic-term/package.nix
index e249d90a1fbf..5171bf3539f3 100644
--- a/pkgs/by-name/co/cosmic-term/package.nix
+++ b/pkgs/by-name/co/cosmic-term/package.nix
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/pop-os/cosmic-term";
     description = "Terminal for the COSMIC Desktop Environment";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ahoneybun ];
+    maintainers = with maintainers; [ ahoneybun nyanbinary ];
     platforms = platforms.linux;
   };
 }
