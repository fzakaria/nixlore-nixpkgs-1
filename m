From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added changelog
Date: Tue, 11 Mar 2025 14:29:28 +0000
Message-ID: <388988.patch.0a7c1dc8afa2@nixpkgs.nixlore.dev>
In-Reply-To: <388988@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988/commits/0a7c1dc8afa23c5c63790faf29a141871a27be63
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/gi/git-dumper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index ddfa3d3dcd7f..afe7fe89fbd2 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -35,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Tool to dump a git repository from a website";
     homepage = "https://github.com/arthaud/git-dumper";
+    changelog = "https://github.com/arthaud/git-dumper/releases/tag/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yechielw ];
     mainProgram = "git-dumper";
