From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rednotebook: 2.35 -> 2.36
Date: Mon, 09 Dec 2024 13:33:38 +0000
Message-ID: <363576.patch.6a4d532bb7f7@nixpkgs.nixlore.dev>
In-Reply-To: <363576@nixpkgs.nixlore.dev>
References: <363576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363576/commits/6a4d532bb7f7c19c5e59ceda567f5f838aa6ce3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/rednotebook/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/rednotebook/default.nix b/pkgs/applications/editors/rednotebook/default.nix
index e977ae20687a..4709d880056b 100644
--- a/pkgs/applications/editors/rednotebook/default.nix
+++ b/pkgs/applications/editors/rednotebook/default.nix
@@ -5,14 +5,14 @@
 
 buildPythonApplication rec {
   pname = "rednotebook";
-  version = "2.35";
+  version = "2.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jendrikseipp";
     repo = "rednotebook";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-sGwdZZ3YGm3sXJoxnYwj6HQcYMnC1pEzba3N9KLfRHM=";
+    tag = "v${version}";
+    sha256 = "sha256-ISwYQPI7qM0+cEdWnHLdrJA/07BUjDP4gzF/GzqNcsE=";
   };
 
   # We have not packaged tests.
