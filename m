From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwin: 6.3.2 -> 6.3.2.1
Date: Wed, 26 Feb 2025 06:54:57 +0000
Message-ID: <385181.patch.f50e86a2a556@nixpkgs.nixlore.dev>
In-Reply-To: <385181@nixpkgs.nixlore.dev>
References: <385181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385181/commits/f50e86a2a5568e3b2c21ef025246cbdc52705c4c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes kwin not starting on some configurations.
---
 pkgs/kde/generated/sources/plasma.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/generated/sources/plasma.json b/pkgs/kde/generated/sources/plasma.json
index ec65aa4f3151..98a5e11dd3b0 100644
--- a/pkgs/kde/generated/sources/plasma.json
+++ b/pkgs/kde/generated/sources/plasma.json
@@ -130,9 +130,9 @@
     "hash": "sha256-rsrHJm3HkTqxBMaweOWluLpZkRgfDjsRSwnj1/+tOhQ="
   },
   "kwin": {
-    "version": "6.3.2",
-    "url": "mirror://kde/stable/plasma/6.3.2/kwin-6.3.2.tar.xz",
-    "hash": "sha256-NlWYDV7NgODFnXMwwBBjLB29SFfpw8Mm8uMVIK/qnKM="
+    "version": "6.3.2.1",
+    "url": "mirror://kde/stable/plasma/6.3.2/kwin-6.3.2.1.tar.xz",
+    "hash": "sha256-5hI+2isf2fZbNgYf2s+WI0Bo0eJPp6M1Ioj01RsvxMI="
   },
   "kwrited": {
     "version": "6.3.2",
