From: "Stanislav Krupoderov" <pashelper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] yandex-browser-corporate: 23.9.1.1016-1 -> 23.11.1.822-1ee
Date: Tue, 13 Feb 2024 12:52:30 +0000
Message-ID: <288535.patch.d44ea92bd81d@nixpkgs.nixlore.dev>
In-Reply-To: <288535@nixpkgs.nixlore.dev>
References: <288535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288535/commits/d44ea92bd81d1a1b066914cd4e6b65ad53c48d83
X-GitHub-Login: iNode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/yandex-browser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
index f7be51477bd4..0f5a0f1bf1bb 100644
--- a/pkgs/applications/networking/browsers/yandex-browser/default.nix
+++ b/pkgs/applications/networking/browsers/yandex-browser/default.nix
@@ -54,13 +54,13 @@
 
 let
   version = {
-    corporate = "23.9.1.1016-1";
+    corporate = "23.11.1.822-1";
     beta = "24.1.1.939-1";
     stable = "24.1.1.917-1";
   }.${edition};
 
   hash = {
-    corporate = "sha256-A/MjphA6vefDzPmShpPbgjDTl4WnCiZWuHofy1Djrzc=";
+    corporate = "sha256-OOcz2dQeVea0vBjF1FyrCsnRR+WrCzfLTd+YXpLJCsI=";
     beta = "sha256-Meswp1aeNTBr79l7XGWqJT9qqUdOfSzIpdL1L29UfJw=";
     stable = "sha256-szi6rQs6K00Wrd/liYroMwD9OqwYWCrQFmZBjRTGESo=";
   }.${edition};
