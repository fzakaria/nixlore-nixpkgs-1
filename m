From: "gotjoshua" <me@1zm.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wip dynamic patch xrdp
Date: Mon, 22 Apr 2024 14:34:48 +0000
Message-ID: <306013.patch.1da33b6881d1@nixpkgs.nixlore.dev>
In-Reply-To: <306013@nixpkgs.nixlore.dev>
References: <306013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306013/commits/1da33b6881d14f9a07f9953af52e6e4f79f4187a
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/xrdp/dynamic_config.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
index 4a19a08b1b46..d53e44055a9e 100644
--- a/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
+++ b/pkgs/applications/networking/remote/xrdp/dynamic_config.patch
@@ -188,7 +188,7 @@ index 61e9e403..0466f61a 100644
  #include "log.h"
  #include "string_calls.h"
 +#include <string.h>
- #include "chansrv/chansrv_common.h"
+ //#include "chansrv/chansrv_common.h"
  
  /***************************************************************************//**
 @@ -47,11 +48,10 @@
