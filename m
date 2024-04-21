From: "Tony Narlock" <tony@git-pull.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxp: Remove kaptan and click dependency (unused)
Date: Sun, 21 Apr 2024 16:50:27 +0000
Message-ID: <305791.patch.f90ad8afb528@nixpkgs.nixlore.dev>
In-Reply-To: <305791@nixpkgs.nixlore.dev>
References: <305791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305791/commits/f90ad8afb528ffbcfcdd2ffaa3e64bfcbd7fa966
X-GitHub-Login: tony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- kaptan: Removed in tmuxp 1.16.0 (2022-10-01)

  https://tmuxp.git-pull.com/history.html#tmuxp-1-16-0-2022-10-01
- click: Removed in tmuxp 1.17.0 (2022-10-09)

  https://tmuxp.git-pull.com/history.html#tmuxp-1-17-0-2022-10-09
---
 pkgs/tools/misc/tmuxp/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/misc/tmuxp/default.nix b/pkgs/tools/misc/tmuxp/default.nix
index 98335cc895cf..f718a59350a9 100644
--- a/pkgs/tools/misc/tmuxp/default.nix
+++ b/pkgs/tools/misc/tmuxp/default.nix
@@ -17,9 +17,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3Packages; [
-    click
     colorama
-    kaptan
     libtmux
   ];
 
