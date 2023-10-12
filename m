From: =?utf-8?q?Luis_Qui=C3=B1ones_Requelme?= <lpaandres2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panicparse: missing package call in top-level
Date: Thu, 12 Oct 2023 04:01:32 +0000
Message-ID: <260591.patch.34c65fe8df3e@nixpkgs.nixlore.dev>
In-Reply-To: <260591@nixpkgs.nixlore.dev>
References: <260591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260591/commits/34c65fe8df3ee0fadb18cff1777086c553b3e5eb
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd8602077e7d..ccd05214a868 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11290,6 +11290,8 @@ with pkgs;
   pandoc-secnos = python3Packages.callPackage ../tools/misc/pandoc-secnos { };
   pandoc-tablenos = python3Packages.callPackage ../tools/misc/pandoc-tablenos { };
 
+  panicparse = callPackage ../tools/misc/panicparse {};
+
   panoply = callPackage ../tools/misc/panoply { };
 
   patray = callPackage ../tools/audio/patray { };
