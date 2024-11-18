From: "Anuragh K.P" <36616831+kpanuragh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update pkgs/tools/security/sublist3r/default.nix
Date: Mon, 18 Nov 2024 17:48:39 +0000
Message-ID: <357035.patch.59919ac23b4a@nixpkgs.nixlore.dev>
In-Reply-To: <357035@nixpkgs.nixlore.dev>
References: <357035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357035/commits/59919ac23b4a8fe1c644694f0af5f8ce83d73da2
X-GitHub-Login: kpanuragh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: aucub <78630225+aucub@users.noreply.github.com>
---
 pkgs/tools/security/sublist3r/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/sublist3r/default.nix b/pkgs/tools/security/sublist3r/default.nix
index 7b46e5749ed5..b79e9479fc4a 100644
--- a/pkgs/tools/security/sublist3r/default.nix
+++ b/pkgs/tools/security/sublist3r/default.nix
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     hash = "";
   };
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     requests
     dnspython
   ];
