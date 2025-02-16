From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages.graphql*: drop
Date: Sun, 16 Feb 2025 13:11:33 +0000
Message-ID: <382557.patch.776868ce7129@nixpkgs.nixlore.dev>
In-Reply-To: <382557@nixpkgs.nixlore.dev>
References: <382557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382557/commits/776868ce712918511e17fe26abcf2a5254a4a3f9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires a uWebSockets.js distribution that is not retrievable from
npmjs.org.
---
 pkgs/development/node-packages/node-packages.json | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 800f52302ad5..755835ccbde7 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -89,9 +89,6 @@
 , "fx"
 , "gatsby-cli"
 , "@gitbeaker/cli"
-, "graphql"
-, "graphql-cli"
-, "graphql-language-service-cli"
 , "grunt-cli"
 , "makam"
 , "gulp"
