From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.resend: 2.56.2 -> 2.57.1
Date: Sat, 12 Dec 2026 09:52:03 +0000
Message-ID: <601225.patch.2515c6918211@nixpkgs.nixlore.dev>
In-Reply-To: <601225@nixpkgs.nixlore.dev>
References: <601225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601225/commits/2515c6918211278a791d0e2ef26576eb99eff649
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/resend/resend-python/compare/v2.56.2...v2.57.1

Changelog: https://github.com/resend/resend-python/releases/tag/v2.57.1
---
 pkgs/development/python-modules/resend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/resend/default.nix b/pkgs/development/python-modules/resend/default.nix
index 9d03601afa43..d17932d58caa 100644
--- a/pkgs/development/python-modules/resend/default.nix
+++ b/pkgs/development/python-modules/resend/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "resend";
-  version = "2.56.2";
+  version = "2.57.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "resend";
     repo = "resend-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7SHg/cFV12T0mrqRo2TaaFFhz+lH9cW9wJQg8nCzIHc=";
+    hash = "sha256-hg0sIaxCc8R0d7iFMhsAErVPYTseRuRSk+D7U3PBwaw=";
   };
 
   build-system = [ setuptools ];
