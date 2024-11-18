From: "Anuragh K.P" <36616831+kpanuragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/tools/security/sublist3r/default.nix
Date: Mon, 18 Nov 2024 17:48:37 +0000
Message-ID: <357035.patch.9316d0b7ca58@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/9316d0b7ca5822670ac15c34db9980af64b61479
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/tools/security/sublist3r/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
index 8c7fc7e0a8fa..5b60fba3878f 100644
--- a/pkgs/tools/security/sublist3r/default.nix
+++ b/pkgs/tools/security/sublist3r/default.nix
@@ -7,7 +7,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "aboul3la";
     repo = "Sublist3r";
-    rev = "master";
+    rev = "refs/tags/${version}";
     sha256 = "nrnb3jAIHw6WXR7VLNmi1YdfMBzHEIiMlGSbrvEi6Uc=";
   };
 
