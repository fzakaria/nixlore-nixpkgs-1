From: "j.r" <j.r@jugendhacker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdroidserver: set mainProgram
Date: Sun, 24 Mar 2024 13:10:27 +0000
Message-ID: <298624.patch.3c4fdc7fb3bd@nixpkgs.nixlore.dev>
In-Reply-To: <298624@nixpkgs.nixlore.dev>
References: <298624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298624/commits/3c4fdc7fb3bd915e1453e08a87bd1b90c4c96ced
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index b2ff0ee3091e..4bf70a004d3e 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -112,5 +112,6 @@ buildPythonApplication rec {
     description = "Server and tools for F-Droid, the Free Software repository system for Android";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ linsui jugendhacker ];
+    mainProgram = "fdroid";
   };
 }
