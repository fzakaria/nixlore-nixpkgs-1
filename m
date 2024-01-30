From: "Joost Polley" <1329994+polleydium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keep the same example throughout abstraction documentation
Date: Tue, 30 Jan 2024 04:02:48 +0000
Message-ID: <284906.patch.eef3b1e61717@nixpkgs.nixlore.dev>
In-Reply-To: <284906@nixpkgs.nixlore.dev>
References: <284906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284906/commits/eef3b1e61717c56baa778a264820b7ef07bd9c25
X-GitHub-Login: joostpolley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure `enablePHP` configuration is present everywhere to avoid confusion
---
 nixos/doc/manual/configuration/abstractions.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/configuration/abstractions.section.md b/nixos/doc/manual/configuration/abstractions.section.md
index bf26e4c51ed3..d6ca62a853dc 100644
--- a/nixos/doc/manual/configuration/abstractions.section.md
+++ b/nixos/doc/manual/configuration/abstractions.section.md
@@ -30,6 +30,7 @@ let
     { adminAddr = "alice@example.org";
       forceSSL = true;
       enableACME = true;
+      enablePHP = true;
     };
 in
 {
@@ -67,6 +68,7 @@ but not `{ let commonConfig = ...; in ...; }` since attributes (as opposed to at
           adminAddr = "alice@example.org";
           forceSSL = true;
           enableACME = true;
+          enablePHP = true;
         };
     in
       { "example.org" = (makeVirtualHost "/webroot/example.org");
