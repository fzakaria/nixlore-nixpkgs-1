From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] readline: adopt
Date: Fri, 11 Dec 2026 20:25:05 +0000
Message-ID: <601012.patch.307411551fd6@nixpkgs.nixlore.dev>
In-Reply-To: <601012@nixpkgs.nixlore.dev>
References: <601012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601012/commits/307411551fd6f7f77808729c4700ee9466eae5fe
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211202505.AKvLixroGju4SW8P8Uba-KAJgO3HxyB6pMBz9852MT4@z>

---
 pkgs/development/libraries/readline/8.3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
index f9d3789834ca..8e1e9ee26d07 100644
--- a/pkgs/development/libraries/readline/8.3.nix
+++ b/pkgs/development/libraries/readline/8.3.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.gpl3Plus;
 
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.aleksi ];
 
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     branch = "8.3";
