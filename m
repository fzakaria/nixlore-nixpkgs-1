From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] erlang: delete unused OTP 24/25 files
Date: Mon, 16 Jun 2025 13:38:16 +0000
Message-ID: <417248.patch.f42b1c40cd19@nixpkgs.nixlore.dev>
In-Reply-To: <417248@nixpkgs.nixlore.dev>
References: <417248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417248/commits/f42b1c40cd19fc2486cd90bed66445ff6ba80618
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/24.nix | 6 ------
 pkgs/development/interpreters/erlang/25.nix | 6 ------
 2 files changed, 12 deletions(-)
 delete mode 100644 pkgs/development/interpreters/erlang/24.nix
 delete mode 100644 pkgs/development/interpreters/erlang/25.nix

diff --git a/pkgs/development/interpreters/erlang/24.nix b/pkgs/development/interpreters/erlang/24.nix
deleted file mode 100644
index d2a841900802..000000000000
--- a/pkgs/development/interpreters/erlang/24.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation {
-  version = "24.3.4.17";
-  sha256 = "sha256-V26pZEyFo+c+ztDDkjDNFK6LTw5xzF8gQYepWGNlGKg=";
-}
diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
deleted file mode 100644
index 7fa30796e44c..000000000000
--- a/pkgs/development/interpreters/erlang/25.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ mkDerivation }:
-
-mkDerivation {
-  version = "25.3.2.19";
-  sha256 = "sha256-fd2YxFx/Skst+jRXAm4nLVxEIriu34lPRuBWvj+qaIk=";
-}
