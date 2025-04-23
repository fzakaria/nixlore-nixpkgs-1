From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] reunion: init at 1.2.1-unstable-2025-04-20
Date: Wed, 23 Apr 2025 12:40:48 +0000
Message-ID: <401111.patch.43118b8a514f@nixpkgs.nixlore.dev>
In-Reply-To: <401111@nixpkgs.nixlore.dev>
References: <401111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401111/commits/43118b8a514feea9f1369af0a864c483d69cdf05
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c22807132215..cf463fc70097 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4676,6 +4676,8 @@ with pkgs;
   inherit (callPackage ../development/misc/resholve { })
     resholve;
 
+  reunion = with python3Packages; toPythonApplication rendez;
+
   reuse = with python3.pkgs; toPythonApplication reuse;
 
   riemann-tools = callPackage ../tools/misc/riemann-tools { };
