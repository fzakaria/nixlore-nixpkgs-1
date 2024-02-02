From: "Malte Janz" <service.malte.j@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add MalteJanz
Date: Fri, 02 Feb 2024 13:17:44 +0000
Message-ID: <285799.patch.c3a83ec52068@nixpkgs.nixlore.dev>
In-Reply-To: <285799@nixpkgs.nixlore.dev>
References: <285799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285799/commits/c3a83ec52068dbef9c6c122b9a4aa2202ace9a8a
X-GitHub-Login: MalteJanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/by-name/lu/ludtwig/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78441bad22c0..fa5f30ad092c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11446,6 +11446,12 @@
     githubId = 1780588;
     name = "Malte Poll";
   };
+  maltejanz = {
+    email = "service.malte.j@protonmail.com";
+    github = "MalteJanz";
+    githubId = 18661391;
+    name = "Malte Janz";
+  };
   malte-v = {
     email = "nixpkgs@mal.tc";
     github = "malte-v";
diff --git a/pkgs/by-name/lu/ludtwig/package.nix b/pkgs/by-name/lu/ludtwig/package.nix
index a50dde6e083c..ba3338b0cd6e 100644
--- a/pkgs/by-name/lu/ludtwig/package.nix
+++ b/pkgs/by-name/lu/ludtwig/package.nix
@@ -19,6 +19,6 @@ rustPlatform.buildRustPackage rec {
     description = "Linter / Formatter for Twig template files which respects HTML and your time.";
     homepage = "https://github.com/MalteJanz/ludtwig";
     license = licenses.mit;
-    maintainers = with maintainers; [ shyim MalteJanz ];
+    maintainers = with maintainers; [ shyim maltejanz ];
   };
 }
