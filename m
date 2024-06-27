From: "Sean Behan" <codebam@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_testing: 6.10-rc1 -> 6.10-rc2
Date: Thu, 27 Jun 2024 14:19:36 +0000
Message-ID: <322919.patch.ecbd106fece1@nixpkgs.nixlore.dev>
In-Reply-To: <322919@nixpkgs.nixlore.dev>
References: <322919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322919/commits/ecbd106fece1ab00390395f1de7feef042b9e175
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3655cb233f8982001c8bf0f78960a60321e7636b)
---
 pkgs/os-specific/linux/kernel/kernels-org.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 035d7de0536b..7750edaca86c 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -1,7 +1,7 @@
 {
     "testing": {
-        "version": "6.10-rc1",
-        "hash": "sha256:006frl76cwi9a4mw7x6vsyazgrjfiz1gn4q4hvpykqql5mar3a05"
+        "version": "6.10-rc2",
+        "hash": "sha256:1c6ipsw7v1j849lmg4llfpm4j140kadi0i1w9fqb1rmfbp7vkp62"
     },
     "6.5": {
         "version": "6.5.13",
