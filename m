From: "goproslowyo" <68455785+goproslowyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add missing cython dependency
Date: Mon, 08 Jul 2024 21:46:35 +0000
Message-ID: <325654.patch.204f06e53135@nixpkgs.nixlore.dev>
In-Reply-To: <325654@nixpkgs.nixlore.dev>
References: <325654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325654/commits/204f06e531357f36bd454897cfcb6a6e3652daaf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b90a3da8ab33a7fed6c84e339cde118696394856)
---
 pkgs/tools/security/onlykey-agent/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/onlykey-agent/default.nix b/pkgs/tools/security/onlykey-agent/default.nix
index 36a1cb284759..bdbf881396e9 100644
--- a/pkgs/tools/security/onlykey-agent/default.nix
+++ b/pkgs/tools/security/onlykey-agent/default.nix
@@ -52,7 +52,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-SbGb7CjcD7cFPvASZtip56B4uxRiFKZBvbsf6sb8fds=";
   };
 
-  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools ];
+  propagatedBuildInputs = with python3Packages; [ lib-agent onlykey-cli setuptools cython ];
 
   # move the python library into the sitePackages.
   postInstall = ''
