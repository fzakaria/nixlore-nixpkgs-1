From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GitHub labeler: add "6.topic: php" configuration
Date: Wed, 13 Mar 2024 16:33:14 +0000
Message-ID: <295643.patch.a045466823da@nixpkgs.nixlore.dev>
In-Reply-To: <295643@nixpkgs.nixlore.dev>
References: <295643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295643/commits/a045466823da6694c071063b2efa4c3b31526e42
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index c3e834b0e7da..35d1d140d94e 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -138,6 +138,14 @@
   - nixos/tests/pantheon.nix
   - pkgs/desktops/pantheon/**/*
 
+"6.topic: php":
+  - doc/languages-frameworks/php.section.md
+  - pkgs/build-support/php/**/*
+  - pkgs/development/interpreters/php/*
+  - pkgs/development/php-packages/**/*
+  - pkgs/test/php/default.nix
+  - pkgs/top-level/php-packages.nix
+
 "6.topic: policy discussion":
   - .github/**/*
 
