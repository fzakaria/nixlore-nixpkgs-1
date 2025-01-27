From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] lintrunner: Removed unnecessary input
Date: Mon, 27 Jan 2025 20:52:19 +0000
Message-ID: <377405.patch.960f37666616@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/960f37666616986bd52a2d7f2ab123cabddf77c1
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lintrunner/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
index acadebbe747e..62d2f1fb04e2 100644
--- a/pkgs/by-name/li/lintrunner/package.nix
+++ b/pkgs/by-name/li/lintrunner/package.nix
@@ -5,7 +5,6 @@
   rustPlatform,
   cargo,
   rustc,
-  python,
 }:
 
 python3Packages.buildPythonApplication rec {
