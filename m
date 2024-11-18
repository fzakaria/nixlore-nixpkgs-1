From: "Anuragh K P" <anuragh.kp@cubettech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Add new maintainer Anuragh K P and update sublist3r version details
Date: Mon, 18 Nov 2024 17:48:34 +0000
Message-ID: <357035.patch.9ef1c0cf6822@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/9ef1c0cf682264bf2a1f49600ce7a4d1b2bf0f24
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Added Anuragh K P (kpanuragh) to the maintainer list with email and GitHub information.
 - Updated the sublist3r package definition to clarify versioning and source details.
---
 maintainers/maintainer-list.nix           | 6 ++++++
 pkgs/tools/security/sublist3r/default.nix | 4 ++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79dab21bad9e..41d24e481c9b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11856,6 +11856,12 @@
     githubId = 1903418;
     name = "Kovacsics Robert";
   };
+  kpanuragh = {
+    email = "kpanuragh@gmail.com";
+    github = "kpanuragh";
+    githubId = 36616831;
+    name = "Anuragh K P";
+  };
   kquick = {
     email = "quick@sparq.org";
     github = "kquick";
diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
index 2237440675aa..bd4c03b2bc0c 100644
--- a/pkgs/tools/security/sublist3r/default.nix
+++ b/pkgs/tools/security/sublist3r/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sublist3r";
-  version = "1.1"; # Version tag or commit hash of the repository
+  version = "1.1";
 
   src = fetchFromGitHub {
     owner = "aboul3la";
     repo = "Sublist3r";
-    rev = "master"; # Or specify a commit hash for a specific version
+    rev = "master";
     sha256 = "nrnb3jAIHw6WXR7VLNmi1YdfMBzHEIiMlGSbrvEi6Uc=";
   };
 
