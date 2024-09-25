From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] openjdk21: remove from `info.json`
Date: Wed, 25 Sep 2024 23:03:16 +0000
Message-ID: <344544.patch.45bb40231383@nixpkgs.nixlore.dev>
In-Reply-To: <344544@nixpkgs.nixlore.dev>
References: <344544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344544/commits/45bb40231383a4488b459c2cca664980b3b63ef0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The derivation doesn’t use this, so it’s confusing and misleading
to have it in there.
---
 pkgs/development/compilers/openjdk/info.json | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/info.json b/pkgs/development/compilers/openjdk/info.json
index d55f95f799ae..ba18cf504923 100644
--- a/pkgs/development/compilers/openjdk/info.json
+++ b/pkgs/development/compilers/openjdk/info.json
@@ -3,10 +3,5 @@
     "version": "22.0.2-ga",
     "repo":    "jdk22u",
     "hash":    "sha256-Zo1LOumkt9zTaPqbDcRL8lVJMqVle0QqzThtIz0JRNo="
-  },
-  "21": {
-    "version": "21.0.3-ga",
-    "repo":    "jdk21u",
-    "hash":    "sha256-zRN16lrc5gtDlTVIQJRRx103w/VbRkatCLeEc9AXWPE="
   }
 }
