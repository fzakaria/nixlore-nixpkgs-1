From: "Joachim Ernst" <joachim.ernst@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sogo: update libwbxml in activesync patch
Date: Thu, 12 Dec 2024 16:09:02 +0000
Message-ID: <364643.patch.457842435af1@nixpkgs.nixlore.dev>
In-Reply-To: <364643@nixpkgs.nixlore.dev>
References: <364643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364643/commits/457842435af1c999e44d04eb4435a96fd5b80cc7
X-GitHub-Login: helsinki-Jo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sogo/enable-activesync.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sogo/enable-activesync.patch b/pkgs/by-name/so/sogo/enable-activesync.patch
index 2c2aba26a211..ede8b23c5ba2 100644
--- a/pkgs/by-name/so/sogo/enable-activesync.patch
+++ b/pkgs/by-name/so/sogo/enable-activesync.patch
@@ -5,7 +5,7 @@
  #import <NGExtensions/NSObject+Logs.h>
  
 -#include <wbxml/wbxml.h>
-+#include <libwbxml-1.0/wbxml/wbxml.h>
++#include <libwbxml-1.1/wbxml/wbxml.h>
  
  #define WBXMLDEBUG 0
  
