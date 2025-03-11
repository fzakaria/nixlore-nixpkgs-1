From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Removed "A" from describtion
Date: Tue, 11 Mar 2025 14:29:27 +0000
Message-ID: <388988.patch.d6feb36ea12f@nixpkgs.nixlore.dev>
In-Reply-To: <388988@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988/commits/d6feb36ea12fb3c7a2d43ae77345ef58e0e80c4f
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/gi/git-dumper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index db77c3b1b9e6..ddfa3d3dcd7f 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   meta = {
-    description = "A tool to dump a git repository from a website";
+    description = "Tool to dump a git repository from a website";
     homepage = "https://github.com/arthaud/git-dumper";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yechielw ];
