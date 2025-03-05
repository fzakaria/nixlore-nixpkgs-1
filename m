From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jobspy: 1.1.75 -> 1.1.77
Date: Wed, 05 Mar 2025 17:00:29 +0000
Message-ID: <387333.patch.5bc03383426e@nixpkgs.nixlore.dev>
In-Reply-To: <387333@nixpkgs.nixlore.dev>
References: <387333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387333/commits/5bc03383426ee57728b72864e2269ac346a4da3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jobspy/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jobspy/default.nix b/pkgs/development/python-modules/jobspy/default.nix
index 79e0ea27d336..1bc23aad9047 100644
--- a/pkgs/development/python-modules/jobspy/default.nix
+++ b/pkgs/development/python-modules/jobspy/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "jobspy";
-  version = "1.1.75";
+  version = "1.1.77";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bunsly";
     repo = "JobSpy";
-    tag = version;
-    hash = "sha256-Wb8opQ3fsCsRuQQ8lwb9luhZbIW/x3OqLYI0PqNsMoc=";
+    tag = "v${version}";
+    hash = "sha256-/cZmUrWZutSRs5tkEEdyUiTBp1zW1baYcymXzo9NO7M=";
   };
 
   pythonRelaxDeps = [
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     description = "Jobs scraper library for job sites";
     downloadPage = "https://github.com/Bunsly/JobSpy";
     homepage = "https://github.com/Bunsly/JobSpy";
-    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${version}";
+    changelog = "https://github.com/Bunsly/JobSpy/releases/tag/${src.tag}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ ethancedwards8 ];
   };
