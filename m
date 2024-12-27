From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cnijfilter2
Date: Fri, 27 Dec 2024 22:32:32 +0000
Message-ID: <368651.c2564070473@nixpkgs.nixlore.dev>
In-Reply-To: <368651@nixpkgs.nixlore.dev>
References: <368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368651#issuecomment-2564070473
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/lgmon3/src/keytext.c b/lgmon3/src/keytext.c
index d0f148f..7a74e93 100755
--- a/lgmon3/src/keytext.c
+++ b/lgmon3/src/keytext.c
@@ -37,6 +37,7 @@
 #include <unistd.h>
 #include <libxml/parser.h>	/* Ver.2.80 */
 #include <string.h>
+#include <stdlib.h>
 
 #include "keytext.h"

```
this patch fixes it
