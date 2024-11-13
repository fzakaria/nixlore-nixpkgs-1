From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: assign PHP label to PHP nixos tests
Date: Wed, 13 Nov 2024 15:13:10 +0000
Message-ID: <355682.patch.2fa5eb4db3ec@nixpkgs.nixlore.dev>
In-Reply-To: <355682@nixpkgs.nixlore.dev>
References: <355682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355682/commits/2fa5eb4db3ecd8c7716931f9c05c7f176c9e5903
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 77ed9da6df72..1a422571b849 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -371,8 +371,9 @@
     - changed-files:
       - any-glob-to-any-file:
         - doc/languages-frameworks/php.section.md
+        - nixos/tests/php/**/*
         - pkgs/build-support/php/**/*
-        - pkgs/development/interpreters/php/*
+        - pkgs/development/interpreters/php/**/*
         - pkgs/development/php-packages/**/*
         - pkgs/test/php/default.nix
         - pkgs/top-level/php-packages.nix
