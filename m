From: =?utf-8?q?=C3=89douard_Lopez?= <edouard-lopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.pure: update project homepage
Date: Tue, 27 May 2025 19:56:10 +0000
Message-ID: <411513.patch.f0df0c4775a6@nixpkgs.nixlore.dev>
In-Reply-To: <411513@nixpkgs.nixlore.dev>
References: <411513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411513/commits/f0df0c4775a6782113889f12e0c2a9f2955578ac
X-GitHub-Login: edouard-lopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docs(pkgs): update `pure` project homepage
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
