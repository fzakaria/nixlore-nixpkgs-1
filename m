From: "Yechiel" <41305372+yechielw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] changed rev to tag
Date: Tue, 11 Mar 2025 14:29:29 +0000
Message-ID: <388988.patch.0cf7edeb08f2@nixpkgs.nixlore.dev>
In-Reply-To: <388988@nixpkgs.nixlore.dev>
References: <388988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388988/commits/0cf7edeb08f246d3b9f1e716c8cf4adfb6c366e2
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Felix Bargfeldt <41747605+Defelo@users.noreply.github.com>
---
 pkgs/by-name/gi/git-dumper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-dumper/package.nix b/pkgs/by-name/gi/git-dumper/package.nix
index afe7fe89fbd2..f959ab6262e0 100644
--- a/pkgs/by-name/gi/git-dumper/package.nix
+++ b/pkgs/by-name/gi/git-dumper/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "arthaud";
     repo = "git-dumper";
-    rev = version;
+    tag = version;
     hash = "sha256-XU+6Od+mC8AV+w7sd8JaMB2Lc81ekeDLDiGGNu6bU0A=";
   };
 
