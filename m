From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] swayest-workstyle: remove maintainer miangraham
Date: Mon, 19 Aug 2024 17:02:36 +0000
Message-ID: <335859.patch.2bd647656316@nixpkgs.nixlore.dev>
In-Reply-To: <335859@nixpkgs.nixlore.dev>
References: <335859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335859/commits/2bd647656316561fced7d66ebe117fc4c18d051e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because theey is inactive.
---
 pkgs/by-name/sw/swayest-workstyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swayest-workstyle/package.nix b/pkgs/by-name/sw/swayest-workstyle/package.nix
index 2867db53f371..6f4490224889 100644
--- a/pkgs/by-name/sw/swayest-workstyle/package.nix
+++ b/pkgs/by-name/sw/swayest-workstyle/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/Lyr-7D1h/swayest_workstyle";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ miangraham ];
+    maintainers = with maintainers; [ ];
     mainProgram = "sworkstyle";
   };
 }
