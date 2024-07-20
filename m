From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add pkgs/build-support/testers/**
Date: Sat, 20 Jul 2024 01:47:30 +0000
Message-ID: <328567.patch.ee12a84c708e@nixpkgs.nixlore.dev>
In-Reply-To: <328567@nixpkgs.nixlore.dev>
References: <328567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328567/commits/ee12a84c708ec8809e37c3b22e9418848cd53c32
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index a233749e74d7..2e7ad654d79b 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -345,6 +345,7 @@
         #       *developed in this repo*;
         #       - not individual tests
         #       - not packages for test frameworks
+        - pkgs/build-support/testers/**
         - nixos/lib/testing/**
         - nixos/lib/test-driver/**
         - nixos/tests/nixos-test-driver/**
