From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] postgrest: add myself as maintainer
Date: Sun, 03 Nov 2024 13:21:33 +0000
Message-ID: <353375.patch.d080f9fc6681@nixpkgs.nixlore.dev>
In-Reply-To: <353375@nixpkgs.nixlore.dev>
References: <353375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353375/commits/d080f9fc66814a4169d569a65975cdb712b96f4b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml         | 2 ++
 pkgs/development/haskell-modules/hackage-packages.nix           | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 960d784c07df..ed1883ad422a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -652,6 +652,8 @@ package-maintainers:
     - minio-hs
     - smtp-mail
     - pdftotext
+  wolfgangwalther:
+    - postgrest
 
 unsupported-platforms:
   Allure:                                       [ platforms.darwin ]
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 540563af0030..1652e68939dc 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -245987,6 +245987,7 @@ self: {
        description = "REST API for any Postgres database";
        license = lib.licenses.mit;
        mainProgram = "postgrest";
+       maintainers = [ lib.maintainers.wolfgangwalther ];
      }) {};
 
   "postgrest-ws" = callPackage
