From: "Mathias Sven" <mathiassven2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] languagetool: fix description on allowOrigin option
Date: Tue, 28 May 2024 17:38:40 +0000
Message-ID: <315412.patch.831f9b605238@nixpkgs.nixlore.dev>
In-Reply-To: <315412@nixpkgs.nixlore.dev>
References: <315412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315412/commits/831f9b6052383685fb2ab536b10b021405742d9d
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/languagetool.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index ba563dace473..c7c9eef88c2d 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -27,7 +27,7 @@ in {
       description = ''
         Set the Access-Control-Allow-Origin header in the HTTP response,
         used for direct (non-proxy) JavaScript-based access from browsers.
-        `null` to allow access from all sites.
+        `"*"` to allow access from all sites.
       '';
     };
 
