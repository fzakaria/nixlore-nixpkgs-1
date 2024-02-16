From: "hashelq" <105644136+hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fix formatting
Date: Fri, 16 Feb 2024 06:54:58 +0000
Message-ID: <289226.patch.041918e00401@nixpkgs.nixlore.dev>
In-Reply-To: <289226@nixpkgs.nixlore.dev>
References: <289226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289226/commits/041918e0040111f42463f4b2d4ec414e674a1b39
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 06ac54961bb3..0d84f4307d95 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1457,7 +1457,6 @@ self: super: with self; {
 
   better-bencode = callPackage ../development/python-modules/better-bencode { };
 
-
   betamax-matchers = callPackage ../development/python-modules/betamax-matchers { };
 
   betamax-serializers = callPackage ../development/python-modules/betamax-serializers { };
