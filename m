From: "Tsunami Noai" <spam@falseblue.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add nim as a dependency
Date: Wed, 20 Mar 2024 14:52:42 +0000
Message-ID: <297473.patch.9943b223c53e@nixpkgs.nixlore.dev>
In-Reply-To: <297473@nixpkgs.nixlore.dev>
References: <297473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297473/commits/9943b223c53eab6dfc48efb4cfd484806f8b16ae
X-GitHub-Login: tsunaminoai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/taskopen/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/taskopen/default.nix b/pkgs/applications/misc/taskopen/default.nix
index 540003c88e59..a95229f7272d 100644
--- a/pkgs/applications/misc/taskopen/default.nix
+++ b/pkgs/applications/misc/taskopen/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   darwin,
+  nim,
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "taskopen";
