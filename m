From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/bash: Define PROMPT_COLOR as 'local'
Date: Wed, 12 Mar 2025 18:21:49 +0000
Message-ID: <389305.patch.87460a578338@nixpkgs.nixlore.dev>
In-Reply-To: <389305@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305/commits/87460a5783383ca818508eb130c6257b4fb881d7
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/bash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index 78509209d475..b5bcc3bf2b24 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -87,7 +87,7 @@ in
               return
             fi
 
-            PROMPT_COLOR="1;31m"
+            local PROMPT_COLOR="1;31m"
             ((UID)) && PROMPT_COLOR="1;32m"
 
             # Emacs term mode doesn't support xterm title escape sequence (\e]0;)
