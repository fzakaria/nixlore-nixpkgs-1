From: "0xthefr34k" <tayayassine6@live.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] exegol: 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 21:10:03 +0000
Message-ID: <389092.patch.4cacc74b83fd@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092/commits/4cacc74b83fd08a3c84c6567218905ca0b3c6e51
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adding the tzlocal for darwin arch
---
 pkgs/by-name/ex/exegol/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 54c4e9efd4a6..c29355dd4343 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -24,6 +24,7 @@ python3.pkgs.buildPythonApplication rec {
       requests
       rich
       argcomplete
+      tzlocal
     ]
     ++ [ xorg.xhost ];
 
