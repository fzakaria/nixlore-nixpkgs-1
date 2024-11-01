From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add nixos label to switch-to-configuration-ng pull requests
Date: Fri, 01 Nov 2024 10:53:02 +0000
Message-ID: <352835.patch.7d6fe54a0630@nixpkgs.nixlore.dev>
In-Reply-To: <352835@nixpkgs.nixlore.dev>
References: <352835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352835/commits/7d6fe54a06303a47568266b6c905dc980fa427bd
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 2a22d38cff16..074116f1d398 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -210,6 +210,7 @@
     - changed-files:
       - any-glob-to-any-file:
         - nixos/**/*
+        - pkgs/by-name/sw/switch-to-configuration-ng/**/*
         - pkgs/os-specific/linux/nixos-rebuild/**/*
 
 "6.topic: nim":
