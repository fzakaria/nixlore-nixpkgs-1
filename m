From: "Erik Alonso" <erikeah@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart: fix nativeBuildInputs, buildInputs and env are not accesible in configurePhase
Date: Sun, 17 Nov 2024 18:14:18 +0000
Message-ID: <356777.patch.e2b53ceec2ea@nixpkgs.nixlore.dev>
In-Reply-To: <356777@nixpkgs.nixlore.dev>
References: <356777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356777/commits/e2b53ceec2eae2a3a35f1d5bc46c4f4e40e5b08f
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dart/build-dart-application/generators.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
index f01a09305dba..8c84f4f58d33 100644
--- a/pkgs/build-support/dart/build-dart-application/generators.nix
+++ b/pkgs/build-support/dart/build-dart-application/generators.nix
@@ -25,6 +25,9 @@ let
     "pname"
     "version"
     "src"
+    "env"
+    "nativeBuildInputs"
+    "buildInputs"
     "sourceRoot"
     "setSourceRoot"
     "preUnpack"
