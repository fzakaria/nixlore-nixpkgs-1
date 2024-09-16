From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: mark CONTRIBUTING.md and README's for "policy discussion"
Date: Mon, 16 Sep 2024 19:20:08 +0000
Message-ID: <342379.patch.7d4a9f22e4e6@nixpkgs.nixlore.dev>
In-Reply-To: <342379@nixpkgs.nixlore.dev>
References: <342379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342379/commits/7d4a9f22e4e686e8303c656b2ef1a6d1b135424c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 9ef1ec30b6e9..148aa3d7c48d 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -270,6 +270,12 @@
     - changed-files:
       - any-glob-to-any-file:
         - .github/**/*
+        - CONTRIBUTING.md
+        - pkgs/README.md
+        - nixos/README.md
+        - maintainers/README.md
+        - lib/README.md
+        - doc/README.md
 
 "6.topic: printing":
   - any:
