From: "hashelq" <105644136+hashelq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update python-packages.nix
Date: Fri, 16 Feb 2024 06:54:57 +0000
Message-ID: <289226.patch.578302f881e1@nixpkgs.nixlore.dev>
In-Reply-To: <289226@nixpkgs.nixlore.dev>
References: <289226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289226/commits/578302f881e1b91995dcdd14c605cf3d2ae11feb
X-GitHub-Login: hashelq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ab985d51f0d..06ac54961bb3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1455,6 +1455,9 @@ self: super: with self; {
 
   betamax = callPackage ../development/python-modules/betamax { };
 
+  better-bencode = callPackage ../development/python-modules/better-bencode { };
+
+
   betamax-matchers = callPackage ../development/python-modules/betamax-matchers { };
 
   betamax-serializers = callPackage ../development/python-modules/betamax-serializers { };
