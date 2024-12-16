From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .github/labeler.yml: add openjfx to Java
Date: Mon, 16 Dec 2024 23:06:33 +0000
Message-ID: <365724.patch.78a8d7a17914@nixpkgs.nixlore.dev>
In-Reply-To: <365724@nixpkgs.nixlore.dev>
References: <365724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365724/commits/78a8d7a1791459513f8391cdbd04d980124d4f09
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index ff0ef5e6f1ef..cf00b6e3e4b6 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -181,6 +181,7 @@
         - pkgs/development/compilers/corretto/**/*
         - pkgs/development/compilers/graalvm/**/*
         - pkgs/development/compilers/openjdk/**/*
+        - pkgs/by-name/op/openjfx/**/*
         - pkgs/development/compilers/semeru-bin/**/*
         - pkgs/development/compilers/temurin-bin/**/*
         - pkgs/development/compilers/zulu/**/*
