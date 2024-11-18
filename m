From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add ruby label for gem changes
Date: Mon, 18 Nov 2024 17:29:58 +0000
Message-ID: <357031.patch.05a28af51bc4@nixpkgs.nixlore.dev>
In-Reply-To: <357031@nixpkgs.nixlore.dev>
References: <357031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357031/commits/05a28af51bc4aadb820b75df01075b11efece23a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index d750cecdbe33..c09970a3beda 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -426,6 +426,7 @@
         - doc/languages-frameworks/ruby.section.md
         - pkgs/development/interpreters/ruby/**/*
         - pkgs/development/ruby-modules/**/*
+        - pkgs/top-level/ruby-packages.nix
 
 "6.topic: rust":
   - any:
