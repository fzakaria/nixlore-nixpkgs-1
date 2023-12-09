From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protonup-ng: add `mainProgram`, fixing `nix run`
Date: Sat, 09 Dec 2023 16:16:35 +0000
Message-ID: <273160.patch.e58fea0a2bc7@nixpkgs.nixlore.dev>
In-Reply-To: <273160@nixpkgs.nixlore.dev>
References: <273160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273160/commits/e58fea0a2bc7d3975d9f02f3983059e4176baff3
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/development/python-modules/protonup-ng/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/protonup-ng/default.nix b/pkgs/development/python-modules/protonup-ng/default.nix
index f79285ce96a7..62a7d2ce53c3 100644
--- a/pkgs/development/python-modules/protonup-ng/default.nix
+++ b/pkgs/development/python-modules/protonup-ng/default.nix
@@ -25,5 +25,6 @@ buildPythonPackage rec {
     description = "CLI program and API to automate the installation and update of GloriousEggroll's Proton-GE";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ Madouura ];
+    mainProgram = "protonup";
   };
 }
