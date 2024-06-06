From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add pnpm to nodejs
Date: Thu, 06 Jun 2024 13:38:08 +0000
Message-ID: <317753.patch.5fd73d9854a2@nixpkgs.nixlore.dev>
In-Reply-To: <317753@nixpkgs.nixlore.dev>
References: <317753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317753/commits/5fd73d9854a28c9a0027e190a3b01b83b037295b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 88c2c6677f29..eb262821d713 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -212,6 +212,7 @@
         - pkgs/development/node-packages/**/*
         - pkgs/development/tools/yarn/*
         - pkgs/development/tools/yarn2nix-moretea/**/*
+        - pkgs/development/tools/pnpm/**/*
         - pkgs/development/web/nodejs/*
 
 "6.topic: ocaml":
