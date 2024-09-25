From: "Murli Tawari" <kraanzu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/do/dooit/package.nix
Date: Wed, 25 Sep 2024 03:55:22 +0000
Message-ID: <344344.patch.7b14260daacb@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344/commits/7b14260daacbe1e977dbe4e6db2cd1dd4b770c34
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/do/dooit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/do/dooit/package.nix b/pkgs/by-name/do/dooit/package.nix
index 3e5704fa8fbd..c4a5de3513fe 100644
--- a/pkgs/by-name/do/dooit/package.nix
+++ b/pkgs/by-name/do/dooit/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchPypi,
   dooit,
   python311,
   testers,
