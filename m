From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add teams topic
Date: Fri, 31 Jan 2025 09:22:06 +0000
Message-ID: <378233.patch.eb14d1ba3883@nixpkgs.nixlore.dev>
In-Reply-To: <378233@nixpkgs.nixlore.dev>
References: <378233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378233/commits/eb14d1ba3883c8fe808a336e1643aba1a38a0735
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index cf00b6e3e4b6..4d03919a0217 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -485,6 +485,12 @@
         - pkgs/development/tcl-modules/**/*
         - pkgs/top-level/tcl-packages.nix
 
+"6.topic: teams":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+          - maintainers/team-list.nix
+
 "6.topic: TeX":
   - any:
     - changed-files:
