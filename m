From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cine: 1.8.8 -> 1.9.3
Date: Tue, 01 Dec 2026 17:18:02 +0000
Message-ID: <596190.patch.5ac69005a0f6@nixpkgs.nixlore.dev>
In-Reply-To: <596190@nixpkgs.nixlore.dev>
References: <596190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596190/commits/5ac69005a0f6c1f7b275507f8380f7d5d261d194
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cine/package.nix b/pkgs/by-name/ci/cine/package.nix
index aae50184937f..e4a505b73943 100644
--- a/pkgs/by-name/ci/cine/package.nix
+++ b/pkgs/by-name/ci/cine/package.nix
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cine";
-  version = "1.8.8";
+  version = "1.9.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "diegopvlk";
     repo = "Cine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-C8gUFeNVc1UNrbEsuTrwz7prekVkUHjeZ/46/eA0CQI=";
+    hash = "sha256-fzazeCQAK3LwhZwGlY3CwXMh6iSOyxdJ9Qsd1jh9x1g=";
     fetchSubmodules = true;
   };
 
