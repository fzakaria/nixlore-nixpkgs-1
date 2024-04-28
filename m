From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labeler.yml: add `8.has: maintainer-list (update)`
Date: Sun, 28 Apr 2024 21:09:24 +0000
Message-ID: <307563.patch.840cf33928e2@nixpkgs.nixlore.dev>
In-Reply-To: <307563@nixpkgs.nixlore.dev>
References: <307563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307563/commits/840cf33928e2a5a0425629f99d9829e078ff881f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For things like tracking new contributors who also add themselves to maintainers.
---
 .github/labeler.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index d7adc601e580..b88f7f5179ec 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -369,3 +369,8 @@
     - changed-files:
       - any-glob-to-any-file:
         - nixos/modules/**/*
+"8.has: maintainer-list (update)":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - maintainers/maintainer-list.nix
