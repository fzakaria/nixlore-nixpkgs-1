From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coz: add aleksana to maintainers
Date: Thu, 17 Oct 2024 04:44:08 +0000
Message-ID: <349202.patch.f8299f4b1838@nixpkgs.nixlore.dev>
In-Reply-To: <349202@nixpkgs.nixlore.dev>
References: <349202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349202/commits/f8299f4b1838ed7d316b6ce34bf3237a52d271b6
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coz/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coz/package.nix b/pkgs/by-name/co/coz/package.nix
index b6febad074cb..90e08f176aaf 100644
--- a/pkgs/by-name/co/coz/package.nix
+++ b/pkgs/by-name/co/coz/package.nix
@@ -48,6 +48,9 @@ python3Packages.buildPythonApplication rec {
     description = "Profiler based on casual profiling";
     mainProgram = "coz";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ zimbatm ];
+    maintainers = with lib.maintainers; [
+      zimbatm
+      aleksana
+    ];
   };
 }
