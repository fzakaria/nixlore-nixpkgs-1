From: "Thomas Singer" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] smartgit: remove unneeded environment variables
Date: Tue, 15 Apr 2025 08:35:31 +0000
Message-ID: <398798.patch.676baac69780@nixpkgs.nixlore.dev>
In-Reply-To: <398798@nixpkgs.nixlore.dev>
References: <398798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398798/commits/676baac6978043673bdcec4b62f027784ac97f8d
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 6d979ecc6c83..e791f07b37c7 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -48,9 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
           libXtst
         ]
       } \
-      --prefix JRE_HOME : ${jre} \
-      --prefix JAVA_HOME : ${jre} \
-      --prefix SMARTGITHG_JAVA_HOME : ${jre} \
+      --prefix SMARTGIT_JAVA_HOME : ${jre} \
     )
     # add missing shebang for start script
     sed -i $out/bin/smartgit \
