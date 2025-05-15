From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] varnish76: 7.6.2 -> 7.6.3
Date: Thu, 15 May 2025 07:55:27 +0000
Message-ID: <407283.patch.b3a468f26364@nixpkgs.nixlore.dev>
In-Reply-To: <407283@nixpkgs.nixlore.dev>
References: <407283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407283/commits/b3a468f26364321a77470a477082510dc61f1b06
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2025/05/13/5
(cherry picked from commit ae36141147442523ad611f45080566e33dcb7b65)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 91eac7da3ced..20f82a117b41 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -112,8 +112,8 @@ in
   };
   # EOL 2025-09-15
   varnish76 = common {
-    version = "7.6.2";
-    hash = "sha256-OFxhDsxj3P61PXb0fMRl6J6+J9osCSJvmGHE+o6dLJo=";
+    version = "7.6.3";
+    hash = "sha256-JwP2Ru6JO3iEa8t91LlrKPkSX7iq9+ilaS2k3+SEVGc=";
   };
   # EOL 2026-03-15
   varnish77 = common {
