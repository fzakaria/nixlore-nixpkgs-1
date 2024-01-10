From: "Harsh Shandilya" <me@msfjarvis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] androidStudioPackages.beta: 2023.2.1.19 -> 2023.2.1.20
Date: Wed, 10 Jan 2024 19:37:58 +0000
Message-ID: <280101.patch.90d3e5027d5b@nixpkgs.nixlore.dev>
In-Reply-To: <280101@nixpkgs.nixlore.dev>
References: <280101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280101/commits/90d3e5027d5bb485e9887aadfdca1707f086fc80
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index da385d13ce4a..a0a6d4fcc0d5 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -14,8 +14,8 @@ let
     sha256Hash = "sha256-XF+XyHGk7dPTBHKcx929qdFHu6hRJWFO382mh4SuWDs=";
   };
   betaVersion = {
-    version = "2023.2.1.19"; # "Android Studio Iguana | 2023.2.1 Beta 1"
-    sha256Hash = "sha256-lfJBX7RLIziiuv805+gdt8xfJkFjy0bSh77/bjkNFH4=";
+    version = "2023.2.1.20"; # "Android Studio Iguana | 2023.2.1 Beta 2"
+    sha256Hash = "sha256-cFEPgFAKkFx0d7PC4fTElTQVrBZMQs0RL3wR+hqTh2I=";
   };
   latestVersion = {
     version = "2023.3.1.3"; # "Android Studio Jellyfish | 2023.3.1 Canary 3"
