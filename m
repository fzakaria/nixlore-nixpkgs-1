From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] knowsmore: bs4 was renamed upstream
Date: Thu, 08 Aug 2024 16:19:29 +0000
Message-ID: <333256.patch.c47e6a7d9b35@nixpkgs.nixlore.dev>
In-Reply-To: <333256@nixpkgs.nixlore.dev>
References: <333256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333256/commits/c47e6a7d9b35f5899430f0264bed6d04afa93bab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/knowsmore/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/tools/security/knowsmore/default.nix b/pkgs/tools/security/knowsmore/default.nix
index 84c02fa4fc40..bd84ac19461c 100644
--- a/pkgs/tools/security/knowsmore/default.nix
+++ b/pkgs/tools/security/knowsmore/default.nix
@@ -21,11 +21,8 @@ python3.pkgs.buildPythonApplication rec {
     "urllib3"
   ];
 
-  pythonRemoveDeps = [ "bs4" ];
-
   build-system = with python3.pkgs; [ setuptools ];
 
-
   dependencies = with python3.pkgs; [
     aioconsole
     ansi2image
