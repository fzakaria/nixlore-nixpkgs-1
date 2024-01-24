From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: add missing attribute to example in dockerTools
Date: Wed, 24 Jan 2024 04:59:17 +0000
Message-ID: <283394.patch.ad83240aadba@nixpkgs.nixlore.dev>
In-Reply-To: <283394@nixpkgs.nixlore.dev>
References: <283394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283394/commits/ad83240aadba865b2a4ef5f997b4cac46d22cb16
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/images/dockertools.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index e732e0472926..0114f039a643 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -676,6 +676,7 @@ If our package sets `includeStorePaths` to `false`, we'll end up with only the f
 dockerTools.streamLayeredImage {
   name = "hello";
   contents = [ hello ];
+  includeStorePaths = false;
 }
 ```
 
