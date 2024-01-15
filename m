From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: add types to template
Date: Mon, 15 Jan 2024 21:39:37 +0000
Message-ID: <281220.patch.cd8f779c5159@nixpkgs.nixlore.dev>
In-Reply-To: <281220@nixpkgs.nixlore.dev>
References: <281220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281220/commits/cd8f779c5159189137941942ce43cec8d0187966
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 4ed9c47aee95..d99323ffe8f0 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -196,16 +196,15 @@ In that case, please open an issue about the particular documentation convention
   Description of what `coolFunction` does.
   `coolFunction` expects a single argument which should be an attribute set, with the following possible attributes:
 
-  `name`
+  `name` (String)
 
   : The name of the resulting image.
 
-  `tag` _optional_
+  `tag` (String, _optional_)
 
   : Tag of the generated image.
 
-    _Default value:_ the output path's hash.
-
+    _Default:_ the output path's hash.
   ```
 
 ## Getting help
