From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-assistant-arknights: 5.10.2 -> 5.12.0-beta-1
Date: Thu, 16 Jan 2025 07:30:59 +0000
Message-ID: <374242.patch.94044ee87fec@nixpkgs.nixlore.dev>
In-Reply-To: <374242@nixpkgs.nixlore.dev>
References: <374242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374242/commits/94044ee87fec8d3b62e2ed6385a9caf84718a194
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporarily updated to beta version to fix build errors on gcc14. The next time it will be automatically switched back to the stable channel by the update script.

I sign this commit both as the upstream committer and as the package's maintainer in nixpkgs.

Upstream commit: https://github.com/MaaAssistantArknights/MaaAssistantArknights/commit/86d422087fd7a97b75519d3f21326c34bca06b4f

Reported-by: https://hydra.nixos.org/build/282160825/nixlog/4
---
 pkgs/by-name/ma/maa-assistant-arknights/pin.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
index af51ef299e24..ea11daff9863 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/pin.json
+++ b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
@@ -1,10 +1,10 @@
 {
   "stable": {
-    "version": "5.10.2",
-    "hash": "sha256-Qyhl6uZy70208j07vaWdwN5GGmX66kkOpA3Ny48PdtI="
+    "version": "5.12.0-beta.1",
+    "hash": "sha256-ZiC6UCXsB+Czb+RAuvv3zENDxgaOKtNZQUEQuV86ggI="
   },
   "beta": {
-    "version": "5.11.0-beta.1",
-    "hash": "sha256-qpzbnfAd7P4f2jFgnCx7gTmZXYUUGreEHRY3/HGbZco="
+    "version": "5.12.0-beta.1",
+    "hash": "sha256-ZiC6UCXsB+Czb+RAuvv3zENDxgaOKtNZQUEQuV86ggI="
   }
 }
