From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-hookshot: 4.5.1 -> 4.6.0
Date: Mon, 18 Dec 2023 19:05:37 +0000
Message-ID: <275244.patch.d55c9eca7a29@nixpkgs.nixlore.dev>
In-Reply-To: <275244@nixpkgs.nixlore.dev>
References: <275244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275244/commits/d55c9eca7a29389eb35938d75856a32c82e4b23f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/4.6.0
(cherry picked from commit 161572971b70adbc72b894457bb99127d2409c86)
---
 pkgs/servers/matrix-synapse/matrix-hookshot/package.json | 2 +-
 pkgs/servers/matrix-synapse/matrix-hookshot/pin.json     | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/matrix-hookshot/package.json b/pkgs/servers/matrix-synapse/matrix-hookshot/package.json
index 5f4e0c309f09..7159d048364d 100644
--- a/pkgs/servers/matrix-synapse/matrix-hookshot/package.json
+++ b/pkgs/servers/matrix-synapse/matrix-hookshot/package.json
@@ -1,6 +1,6 @@
 {
   "name": "matrix-hookshot",
-  "version": "4.5.1",
+  "version": "4.6.0",
   "description": "A bridge between Matrix and multiple project management services, such as GitHub, GitLab and JIRA.",
   "main": "lib/app.js",
   "repository": "https://github.com/matrix-org/matrix-hookshot",
diff --git a/pkgs/servers/matrix-synapse/matrix-hookshot/pin.json b/pkgs/servers/matrix-synapse/matrix-hookshot/pin.json
index e27f39681c78..f3986eeb4d46 100644
--- a/pkgs/servers/matrix-synapse/matrix-hookshot/pin.json
+++ b/pkgs/servers/matrix-synapse/matrix-hookshot/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "4.5.1",
-  "srcHash": "sha256-uqLpwgVEfwcMTeGMDn3lDUD91GHPNyWHmCSPxuV/VC0=",
-  "yarnHash": "08dw9vbhlmqwj2nah6fv1b2sf15ibl5kg38ghkxkbccs4j7adans",
-  "cargoHash": "sha256-bIpsQni3kaoYCGLz01YdauYM8ybpx+BvVTiB6N72rIA="
+  "version": "4.6.0",
+  "srcHash": "sha256-Z+i9v7LH7IpM2TbBONrwe+fcqsLqlUeOOT2D1+CUEMk=",
+  "yarnHash": "02iwhcspawgh73qf45kdz422np868dbzgddpr14bv14dx4hj431d",
+  "cargoHash": "sha256-h10JUVATFWk4CBMGrQ5WMEuYkRk7eToPLylUwwOA/BY="
 }
