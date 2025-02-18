From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] atlauncher: update dependencies after changes to gradle build support
Date: Tue, 18 Feb 2025 14:17:18 +0000
Message-ID: <383115.patch.c0cc61bb6e40@nixpkgs.nixlore.dev>
In-Reply-To: <383115@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115/commits/c0cc61bb6e40ce5b69cc5c925e59be84bb721b23
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is due to the fact that the atlauncher build uses the
jitpack.io registry which makes the latest git commit of a project
available as a maven dependency.
---
 pkgs/by-name/at/atlauncher/deps.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/deps.json b/pkgs/by-name/at/atlauncher/deps.json
index f63cf02eb6b1..5620c1dd22f1 100644
--- a/pkgs/by-name/at/atlauncher/deps.json
+++ b/pkgs/by-name/at/atlauncher/deps.json
@@ -3,12 +3,12 @@
  "!version": 1,
  "https://jitpack.io/com": {
   "github/ATLauncher/gradle-macappbundle#build/d22f8cdb94": {
-   "jar": "sha256-rBqYi12MUWdwuNbFSlYO0tREzcDpfXI3VRPVV/DRZ+c=",
-   "module": "sha256-JlSHpEtQuOO3/qIdidXBZ21IjieA7PE2b0ui7aimdxc=",
-   "pom": "sha256-ySbX7ZLlXt7l+JcGEqV/peu6T+h7oJp6s/d95XQdIVo="
+   "jar": "sha256-XGbB0YmVOlFzeMMuiQBUfrVV0jGTBH85Wm21cf8dyYY=",
+   "module": "sha256-25APuhfYsPYE1BvjyEeUVgYe6rltpVQWO8uez/tYlyg=",
+   "pom": "sha256-8MUNJG8NS3abzf9rXbna7Hb7AEnJ40BUWpWDuVH2u8E="
   },
   "github/ATLauncher/gradle-macappbundle#edu.sc.seis.macAppBundle.gradle.plugin/d22f8cdb94": {
-   "pom": "sha256-9LZJTFfyVUyMXTgn2ifGyXEPLfPJ6tmlY8qSWEO0YmU="
+   "pom": "sha256-h6uFT6m8D6PFne5X8OXRaB273/LKX4wD7WVsivFDEOM="
   },
   "github/MCRcortex#nekodetector/Version-1.1-pre": {
    "jar": "sha256-5K2d2tmaNRavJFLe9oIv1RxNUoSUsWbZla7B0Z+4f9U=",
