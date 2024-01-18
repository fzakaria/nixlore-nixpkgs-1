From: "Felipe Silva" <git@felipeqq2.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legendary-gl: add main program
Date: Thu, 18 Jan 2024 00:33:29 +0000
Message-ID: <281658.patch.6dbaf744d62e@nixpkgs.nixlore.dev>
In-Reply-To: <281658@nixpkgs.nixlore.dev>
References: <281658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281658/commits/6dbaf744d62e1fb19cc360f0cebbf850f32b5e3f
X-GitHub-Login: felipeqq2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/legendary-gl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index 355002d716f1..7d339681f333 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -35,6 +35,7 @@ buildPythonApplication rec {
     homepage = "https://github.com/derrod/legendary";
     license = licenses.gpl3;
     maintainers = with maintainers; [ equirosa ];
+    mainProgram = "legendary";
   };
 
   passthru.updateScript = gitUpdater { };
