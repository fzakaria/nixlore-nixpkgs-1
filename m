From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trivy: 0.56.1 -> 0.56.2
Date: Thu, 10 Oct 2024 20:26:05 +0000
Message-ID: <347798.patch.f197a39ab632@nixpkgs.nixlore.dev>
In-Reply-To: <347798@nixpkgs.nixlore.dev>
References: <347798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347798/commits/f197a39ab632757079a788c8491d7836c7a6fbac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aquasecurity/trivy/compare/refs/tags/v0.56.1...v0.56.2

Changelog: https://github.com/aquasecurity/trivy/releases/tag/v0.56.2
---
 pkgs/tools/admin/trivy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
index 7643e4a71292..ebbae9ad48c1 100644
--- a/pkgs/tools/admin/trivy/default.nix
+++ b/pkgs/tools/admin/trivy/default.nix
@@ -11,13 +11,13 @@
 
 buildGoModule rec {
   pname = "trivy";
-  version = "0.56.1";
+  version = "0.56.2";
 
   src = fetchFromGitHub {
     owner = "aquasecurity";
     repo = "trivy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gVRmSWcWTO1HZ6K2N1sSZchSq2xMc60W+ImHU0xEnA0=";
+    hash = "sha256-wqiFUiNZ3VG4c/QkoliU2BtqanyC4GwlwUZomOX3VrU=";
   };
 
   # Hash mismatch on across Linux and Darwin
