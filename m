From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cwltool: 3.1.20241217163858 -> 3.1.20250110105449
Date: Wed, 05 Mar 2025 08:03:01 +0000
Message-ID: <387226.patch.2ad000b54039@nixpkgs.nixlore.dev>
In-Reply-To: <387226@nixpkgs.nixlore.dev>
References: <387226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387226/commits/2ad000b54039913901f37488f49045fb4298c9b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/common-workflow-language/cwltool/compare/refs/tags/3.1.20241217163858...3.1.20250110105449

Changelog: https://github.com/common-workflow-language/cwltool/releases/tag/3.1.20250110105449
---
 pkgs/by-name/cw/cwltool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
index 15f387b7e131..57cf3be6963c 100644
--- a/pkgs/by-name/cw/cwltool/package.nix
+++ b/pkgs/by-name/cw/cwltool/package.nix
@@ -25,14 +25,14 @@ with py.pkgs;
 
 py.pkgs.buildPythonApplication rec {
   pname = "cwltool";
-  version = "3.1.20241217163858";
+  version = "3.1.20250110105449";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "common-workflow-language";
     repo = "cwltool";
     tag = version;
-    hash = "sha256-46x/7ewnt1eTu+1GdmPUExpiFfYE3mN8N8VFMM4r1Vk=";
+    hash = "sha256-V0CQiNkIw81s6e9224qcfbsOqBvMo34q+lRURpRetKs=";
   };
 
   postPatch = ''
