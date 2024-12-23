From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: 1.9.3-unstable -> 1.9.4
Date: Mon, 23 Dec 2024 14:21:55 +0000
Message-ID: <367654.patch.87b6a998344c@nixpkgs.nixlore.dev>
In-Reply-To: <367654@nixpkgs.nixlore.dev>
References: <367654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367654/commits/87b6a998344c79f6fdfb195963a3f61357f16456
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index 557e6ddfb701..0cc0b3c7c510 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -16,7 +16,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "ranger";
-  version = "1.9.3-unstable-2023-08-23";
+  version = "1.9.4";
 
   src = fetchFromGitHub {
     owner = "ranger";
