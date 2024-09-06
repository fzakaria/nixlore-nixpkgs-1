From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] olm: fix typo in `knownVulnerabilities` message
Date: Fri, 06 Sep 2024 22:40:32 +0000
Message-ID: <340210.patch.d7aa3208b77b@nixpkgs.nixlore.dev>
In-Reply-To: <340210@nixpkgs.nixlore.dev>
References: <340210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340210/commits/d7aa3208b77b05f1f0ac7f5480badd8c736c4ee5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad35d0cda7cafe8535b50b32bfbfe26ddcc7a76d)
---
 pkgs/development/libraries/olm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/olm/default.nix b/pkgs/development/libraries/olm/default.nix
index f0a6c47d4ca7..c83b84fe71e1 100644
--- a/pkgs/development/libraries/olm/default.nix
+++ b/pkgs/development/libraries/olm/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
       It is not known if the issues can be exploited over the network in
       practical conditions. Upstream does not believe such an attack is
       feasible, but has stated that the library should not be used going
-      forward, and there are no plans to move to a another cryptography
+      forward, and there are no plans to move to another cryptography
       implementation or otherwise further maintain the library at all.
 
       You should make an informed decision about whether to override this
