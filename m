From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] librewolf-bin-unwrapped: 138.0.3-1 -> 138.0.4-1
Date: Thu, 29 May 2025 08:37:08 +0000
Message-ID: <412008.patch.857b4ec4814e@nixpkgs.nixlore.dev>
In-Reply-To: <412008@nixpkgs.nixlore.dev>
References: <412008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412008/commits/857b4ec4814ea673dfe232abab3df8c85bd924e7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5fceb3f831c77cab064201076ab022328c56df0)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index b9f5ba1932e0..72ddc32becc6 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -37,7 +37,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "138.0.3-1";
+  version = "138.0.4-1";
 in
 
 stdenv.mkDerivation {
@@ -47,9 +47,9 @@ stdenv.mkDerivation {
     url = "https://gitlab.com/api/v4/projects/44042130/packages/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        i686-linux = "sha256-GlXMfSqG8z4pzGivjuEKhsL8fbkYH4feDOVtFCGLYxA=";
-        x86_64-linux = "sha256-Pi/KIimmQTpQeksKFyZLpss20Khti9Y4Dv2I45HfMHw=";
-        aarch64-linux = "sha256-9e8Cg5q74YT249AwzpqQzIWVtdDBvvOl7YnVGfcVWXY=";
+        i686-linux = "sha256-9lHQQ9DGfIIjMhvtorrFTHjjt+qCFRdhgLmkDYn5/sI=";
+        x86_64-linux = "sha256-N4MmZgYtezRzofuxPreWM+MrPZbgrh/jhBtDqHndFzw=";
+        aarch64-linux = "sha256-y4wR6RgtEesvogy+fRtVwY6dMMrrC/bPjH35N/ARI2U=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
