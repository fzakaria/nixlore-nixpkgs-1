From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tab: re-enable darwin tests
Date: Wed, 09 Jul 2025 19:56:42 +0000
Message-ID: <423882.patch.589931453a17@nixpkgs.nixlore.dev>
In-Reply-To: <423882@nixpkgs.nixlore.dev>
References: <423882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423882/commits/589931453a17338bed728330d1835d9dc02083cf
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tab/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ta/tab/package.nix b/pkgs/by-name/ta/tab/package.nix
index 9bd7719ae29c..4380dfad8162 100644
--- a/pkgs/by-name/ta/tab/package.nix
+++ b/pkgs/by-name/ta/tab/package.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [ python3 ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   checkTarget = "test";
 
   installPhase = ''
