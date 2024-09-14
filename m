From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lacus: relax gunicorn
Date: Sat, 14 Sep 2024 00:01:23 +0000
Message-ID: <341693.patch.ae9a663abb84@nixpkgs.nixlore.dev>
In-Reply-To: <341693@nixpkgs.nixlore.dev>
References: <341693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341693/commits/ae9a663abb849b690f155225554be0a3f7212527
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lacus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lacus/package.nix b/pkgs/by-name/la/lacus/package.nix
index 5350408e8c0a..0c5633b15aec 100644
--- a/pkgs/by-name/la/lacus/package.nix
+++ b/pkgs/by-name/la/lacus/package.nix
@@ -16,6 +16,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "gunicorn"
     "psutil"
     "redis"
   ];
