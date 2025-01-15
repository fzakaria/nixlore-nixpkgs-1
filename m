From: "Joseph Finlayson" <joseph.finlayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add josephfinlayson
Date: Wed, 15 Jan 2025 07:53:32 +0000
Message-ID: <373955.patch.5189bd2cac55@nixpkgs.nixlore.dev>
In-Reply-To: <373955@nixpkgs.nixlore.dev>
References: <373955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373955/commits/5189bd2cac55644959d1e85a035fbf6a1d7a04ff
X-GitHub-Login: josephfinlayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/by-name/si/simplenote/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c895898d1ac3..e5110eb66490 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11218,6 +11218,12 @@
     github = "jooooscha";
     githubId = 57965027;
   };
+  josephfinlayson = {
+    email = "joseph@innocentspark.com";
+    github = "josephfinlayson";
+    githubId = 1572410;
+    name = "Joseph Finlayson";
+  };
   josephst = {
     name = "Joseph Stahl";
     email = "hello@josephstahl.com";
diff --git a/pkgs/by-name/si/simplenote/package.nix b/pkgs/by-name/si/simplenote/package.nix
index 976f7b73c9b1..dec6df9fffdf 100644
--- a/pkgs/by-name/si/simplenote/package.nix
+++ b/pkgs/by-name/si/simplenote/package.nix
@@ -52,5 +52,6 @@ appimageTools.wrapType2 {
     homepage = "https://github.com/Automattic/simplenote-electron";
     license = licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ josephfinlayson ];
   };
 }
