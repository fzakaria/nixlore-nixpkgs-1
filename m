From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] todoman: migrate to pytest-cov-stub
Date: Tue, 30 Jul 2024 17:05:09 +0000
Message-ID: <331129.patch.1147e0b3a142@nixpkgs.nixlore.dev>
In-Reply-To: <331129@nixpkgs.nixlore.dev>
References: <331129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331129/commits/1147e0b3a1425eddb94325a5842cccdba39c0fb4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9fa22ab0f11c7e9210a8fc43be6a45985374df41)
---
 pkgs/applications/office/todoman/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/todoman/default.nix b/pkgs/applications/office/todoman/default.nix
index d53306e77904..24f912e2728a 100644
--- a/pkgs/applications/office/todoman/default.nix
+++ b/pkgs/applications/office/todoman/default.nix
@@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication rec {
     hypothesis
     pytestCheckHook
     glibcLocales
-    pytest-cov
+    pytest-cov-stub
   ];
 
   LC_ALL = "en_US.UTF-8";
