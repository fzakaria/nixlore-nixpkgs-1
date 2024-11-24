From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] decent-sampler: add chewblacka to maintainers
Date: Sun, 24 Nov 2024 12:16:29 +0000
Message-ID: <358695.patch.32994b23dde9@nixpkgs.nixlore.dev>
In-Reply-To: <358695@nixpkgs.nixlore.dev>
References: <358695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358695/commits/32994b23dde9e36e8ecf76d5569611c6da4c8cf0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79b157542cab5646831ca7208b5c7b2060f66c9d)
---
 pkgs/by-name/de/decent-sampler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
index ce7418d559a4..dc1a28832b79 100644
--- a/pkgs/by-name/de/decent-sampler/package.nix
+++ b/pkgs/by-name/de/decent-sampler/package.nix
@@ -88,6 +88,6 @@ buildFHSEnv {
     # that it is released under.
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ adam248 ];
+    maintainers = with maintainers; [ adam248 chewblacka ];
   };
 }
