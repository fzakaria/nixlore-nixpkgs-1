From: "Rishabh5321" <40533251+Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Changes removed Maintainer for now
Date: Wed, 02 Apr 2025 15:07:01 +0000
Message-ID: <395512.patch.69724d3e98b5@nixpkgs.nixlore.dev>
In-Reply-To: <395512@nixpkgs.nixlore.dev>
References: <395512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395512/commits/69724d3e98b5a8ab4837a903ab2b375dd6468262
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-control/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
index d00ef6f42192..6cdde694f372 100644
--- a/pkgs/by-name/be/better-control/package.nix
+++ b/pkgs/by-name/be/better-control/package.nix
@@ -113,9 +113,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     platforms = platforms.linux;
     mainProgram = "better-control";
-    maintainers = with maintainers; [
-      quantumvoid
-      nekrooo
-    ];
   };
 }
