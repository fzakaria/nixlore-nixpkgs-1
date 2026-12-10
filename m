From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] python3Packages.trustme: 1.2.1 -> 1.3.0
Date: Thu, 10 Dec 2026 21:06:14 +0000
Message-ID: <600497.patch.85d5dd5b1e1f@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/85d5dd5b1e1fc8fe0dfa10499b2d1b796d3568b4
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210614.sgG-aogubcifXJgdN_8Z5oa4d7QnWqsKs2sTwepfAwM@z>

changelog: https://trustme.readthedocs.io/en/latest/#trustme-1-3-0-2026-08-05
diff: https://github.com/python-trio/trustme/compare/v1.2.1...v1.3.0
---
 pkgs/development/python-modules/trustme/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trustme/default.nix b/pkgs/development/python-modules/trustme/default.nix
index 21738ca453b4..2edcd4df553c 100644
--- a/pkgs/development/python-modules/trustme/default.nix
+++ b/pkgs/development/python-modules/trustme/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trustme";
-  version = "1.2.1";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-trio";
     repo = "trustme";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x8Dx+/PMfeyP/WJdVvAfuMcVprYQLlCetekVh8IBU8I=";
+    hash = "sha256-frHFg6/gAzopJNKOkdF8K13YQnt9cK8oqmFsov90GQM=";
   };
 
   build-system = [ hatchling ];
