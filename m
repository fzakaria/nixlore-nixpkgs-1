From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nodejs_18: 18.19.1 -> 18.20.0"
Date: Thu, 28 Mar 2024 18:48:52 +0000
Message-ID: <299809.patch.aeae82eb6b4e@nixpkgs.nixlore.dev>
In-Reply-To: <299809@nixpkgs.nixlore.dev>
References: <299809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299809/commits/aeae82eb6b4e2e423791eb2b15618383a5a11264
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b5e930a583294d194f3ba807283552b25f8a2888.
---
 pkgs/development/web/nodejs/v18.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index 3fffdf909e6c..bc86d6c89dbd 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -19,8 +19,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "18.20.0";
-  sha256 = "sha256-BMhneaLMfu/fzzeanYWIOqHTsdyJCbYiGxY2hIF4VqQ=";
+  version = "18.19.1";
+  sha256 = "sha256-CQ+WouzeCAtrOCxtZCvKXQvkcCp4y1Vb578CsgvRbe0=";
   patches = [
     ./disable-darwin-v8-system-instrumentation.patch
     ./bypass-darwin-xcrun-node16.patch
