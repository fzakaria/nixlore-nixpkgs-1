From: "Martin Madsen" <mj@factbird.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynamodb-local: add java.naming module for JRE
Date: Thu, 28 Mar 2024 20:46:58 +0000
Message-ID: <299833.patch.8fc2f26f4d1f@nixpkgs.nixlore.dev>
In-Reply-To: <299833@nixpkgs.nixlore.dev>
References: <299833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299833/commits/8fc2f26f4d1fca0f5f0d95c304ffebfe68a0458e
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 2.3.0 of DynamoDB Local depends on the java.naming module.
---
 pkgs/by-name/dy/dynamodb-local/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dy/dynamodb-local/package.nix b/pkgs/by-name/dy/dynamodb-local/package.nix
index b22a5c2fd8c7..846f8cac68b4 100644
--- a/pkgs/by-name/dy/dynamodb-local/package.nix
+++ b/pkgs/by-name/dy/dynamodb-local/package.nix
@@ -19,6 +19,7 @@ let
       "java.xml"
       "java.desktop"
       "java.management"
+      "java.naming"
     ];
     jdk = jdk_headless;
   };
