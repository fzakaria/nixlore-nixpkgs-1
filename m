From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wike: 3.1.0 -> 3.1.1
Date: Thu, 30 Jan 2025 22:54:55 +0000
Message-ID: <378149.patch.3ba738af8c04@nixpkgs.nixlore.dev>
In-Reply-To: <378149@nixpkgs.nixlore.dev>
References: <378149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378149/commits/3ba738af8c04daa012189efdd3b209a0f6bcae54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hugolabe/Wike/compare/3.1.0...3.1.1
(cherry picked from commit b0e94ecf2631f6f3bb9d4f7f37b3cce14569180f)
---
 pkgs/by-name/wi/wike/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index bb07db3b58d6..ccf7c94adaf9 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -20,14 +20,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "wike";
-  version = "3.1.0";
+  version = "3.1.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "hugolabe";
     repo = "Wike";
     rev = version;
-    hash = "sha256-Wx0jMO9a2K22zIU0B++0ZtPzLi+PrsJ5Sw8Sb8BODdU=";
+    hash = "sha256-Unw+r8NlfaSn/UCtdnkCCsC6xM33Qy6hQdUg/4bIG+I=";
   };
 
   nativeBuildInputs = [
