From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add COSMIC topic
Date: Tue, 29 Apr 2025 21:10:31 +0000
Message-ID: <402913.patch.83247c0d415a@nixpkgs.nixlore.dev>
In-Reply-To: <402913@nixpkgs.nixlore.dev>
References: <402913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402913/commits/83247c0d415ace64066add427179c7e6878cf6b5
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 0d1a59489084..4c86c6efa30b 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -40,6 +40,16 @@
         - pkgs/development/coq-modules/**/*
         - pkgs/top-level/coq-packages.nix
 
+"6.topic: COSMIC":
+  - any:
+    - changed-files:
+      - any-glob-to-any-file:
+        - nixos/modules/services/desktop-managers/cosmic.nix
+        - nixos/modules/services/display-managers/cosmic-greeter.nix
+        - nixos/tests/cosmic.nix
+        - pkgs/by-name/co/cosmic-*/**/*
+        - pkgs/by-name/xd/xdg-desktop-portal-cosmic/*
+
 "6.topic: crystal":
   - any:
     - changed-files:
