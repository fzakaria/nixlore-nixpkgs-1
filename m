From: =?utf-8?q?=C3=89douard_Lopez?= <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: update project homepage
Date: Mon, 19 May 2025 18:41:07 +0000
Message-ID: <408822.patch.de126882b999@nixpkgs.nixlore.dev>
In-Reply-To: <408822@nixpkgs.nixlore.dev>
References: <408822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408822/commits/de126882b999f631bb90c0a358d115396b1c242a
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see decision to migrate to organization: https://github.com/pure-fish/pure/issues/249#issuecomment-751510259
---
 pkgs/shells/fish/plugins/pure.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/pure.nix b/pkgs/shells/fish/plugins/pure.nix
index c5a288b8f027..9027ad49587d 100644
--- a/pkgs/shells/fish/plugins/pure.nix
+++ b/pkgs/shells/fish/plugins/pure.nix
@@ -28,7 +28,7 @@ buildFishPlugin rec {
 
   meta = {
     description = "Pretty, minimal and fast Fish prompt, ported from zsh";
-    homepage = "https://github.com/rafaelrinaldi/pure";
+    homepage = "https://github.com/pure-fish/pure";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ euxane ];
   };
