From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bat-extras: add broken comment
Date: Tue, 07 Jan 2025 20:36:51 +0000
Message-ID: <371913.patch.adf873d0ab27@nixpkgs.nixlore.dev>
In-Reply-To: <371913@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913/commits/adf873d0ab27d236868fefdc18cacdc84eafb7ee
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
index b831aa86edca..d5bd52641da9 100644
--- a/pkgs/tools/misc/bat-extras/default.nix
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -103,6 +103,7 @@ let
       license = with licenses; [ mit ];
       maintainers = with maintainers; [ bbigras ];
       platforms = platforms.all;
+      # not compatible with bat 0.25.0
       broken = true;
     };
   };
