From: "Aos Dabbagh" <25783780+aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc(livebook): Fix small spelling mistake
Date: Mon, 16 Sep 2024 18:57:08 +0000
Message-ID: <342373.patch.44a4c266c3ed@nixpkgs.nixlore.dev>
In-Reply-To: <342373@nixpkgs.nixlore.dev>
References: <342373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342373/commits/44a4c266c3ed54494a559e22a05a96b14043f44c
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/development/livebook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
index 3861d18e4ab5..ca227e2ad22c 100644
--- a/nixos/modules/services/development/livebook.nix
+++ b/nixos/modules/services/development/livebook.nix
@@ -46,7 +46,7 @@ in
       type = with lib.types; nullOr lib.types.path;
       default = null;
       description = ''
-        Additional dnvironment file as defined in {manpage}`systemd.exec(5)`.
+        Additional environment file as defined in {manpage}`systemd.exec(5)`.
 
         Secrets like {env}`LIVEBOOK_PASSWORD` (which is used to specify the
         password needed to access the livebook site) or {env}`LIVEBOOK_COOKIE`
