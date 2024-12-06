From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! doc: include nixdoc for `lib.fetchers`
Date: Fri, 06 Dec 2024 15:16:00 +0000
Message-ID: <362453.patch.ac754efeeb91@nixpkgs.nixlore.dev>
In-Reply-To: <362453@nixpkgs.nixlore.dev>
References: <362453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362453/commits/ac754efeeb91a0f14c4c0266debec95700d6e405
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/lib-function-docs.nix | 2 +-
 doc/redirects.json                    | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index ac71539ac262..0ffd8302a5a2 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -50,7 +50,7 @@
     }
     {
       name = "fetchers";
-      description = "functions which can be reused across [fetchers](#chap-pkgs-fetchers)";
+      description = "functions which can be reused across fetchers";
     }
     {
       name = "filesystem";
diff --git a/doc/redirects.json b/doc/redirects.json
index 311ca1ff4af7..e35630d50c81 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -155,6 +155,9 @@
   "sec-functions-library-cli": [
     "index.html#sec-functions-library-cli"
   ],
+  "sec-functions-library-fetchers": [
+    "index.html#sec-functions-library-fetchers"
+  ],
   "sec-functions-library-generators": [
     "index.html#sec-functions-library-generators"
   ],
