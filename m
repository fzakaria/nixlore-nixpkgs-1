From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use separator that allows for more items in the type declaration
Date: Mon, 15 Jan 2024 21:39:39 +0000
Message-ID: <281220.patch.d6a12ff1f1fd@nixpkgs.nixlore.dev>
In-Reply-To: <281220@nixpkgs.nixlore.dev>
References: <281220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281220/commits/d6a12ff1f1fdc79e80941374cbb1a65da728f1ec
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniel Sidhion <DanielSidhion@users.noreply.github.com>
---
 doc/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/README.md b/doc/README.md
index 1ad0a08bf1bc..c839da9e3e78 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -201,7 +201,7 @@ In that case, please open an issue about the particular documentation convention
 
   : The name of the resulting image.
 
-  `tag` (String, _optional_)
+  `tag` (String; _optional_)
 
   : Tag of the generated image.
 
