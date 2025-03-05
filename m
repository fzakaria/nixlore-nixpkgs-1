From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkg: remove unicode arrow
Date: Wed, 05 Mar 2025 01:43:58 +0000
Message-ID: <387148.patch.bd3931258405@nixpkgs.nixlore.dev>
In-Reply-To: <387148@nixpkgs.nixlore.dev>
References: <387148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387148/commits/bd3931258405c5faeb5ca2ee0e9079a1822c990a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disallowing unicode characters is always a good idea in plain text things like PR and commit titles and I wouldn't even know how to search for it since I don't know where it is on my keyboard or which of the many unicode arrows it is.
---
 pkgs/README.md | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 5771f7e1adbd..d2f6155c59b1 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -132,8 +132,6 @@ Now that this is out of the way. To add a package to Nixpkgs:
 
     https://www.mozilla.org/en-US/firefox/55.0/releasenotes/
 
-(using "→" instead of "->" is also accepted)
-
 ## Category Hierarchy
 [categories]: #category-hierarchy
 
