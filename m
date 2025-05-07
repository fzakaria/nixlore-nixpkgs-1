From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-2_2: remove left-over, unused, darwin.Security
Date: Wed, 07 May 2025 17:20:39 +0000
Message-ID: <404987.patch.cd355600100b@nixpkgs.nixlore.dev>
In-Reply-To: <404987@nixpkgs.nixlore.dev>
References: <404987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404987/commits/cd355600100b3fceb9baa6447efecf6c96a0aa88
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-2_2/package.nix           | 1 -
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-2_2/package.nix b/pkgs/by-name/ni/nim-2_2/package.nix
index 0253925887ce..61f58db18dae 100644
--- a/pkgs/by-name/ni/nim-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-2_2/package.nix
@@ -9,7 +9,6 @@
   openssl,
   pcre,
   nim-unwrapped-2_2 ? buildPackages.nim-unwrapped-2_2,
-  Security ? darwin.Security,
 }:
 
 let
diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index 5c2504413a03..f2a00ece01c0 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -10,7 +10,6 @@
   readline,
   sqlite,
   darwin,
-  Security ? darwin.Security,
 }:
 
 let
