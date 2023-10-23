From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] redshift: set meta.mainProgram
Date: Mon, 23 Oct 2023 06:06:47 +0000
Message-ID: <262862.patch.31806129f67d@nixpkgs.nixlore.dev>
In-Reply-To: <262862@nixpkgs.nixlore.dev>
References: <262862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262862/commits/31806129f67d79395638be04e8b68e28befccc44
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/redshift/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
index 7c2470ce1ae3..3130d30d8c83 100644
--- a/pkgs/applications/misc/redshift/default.nix
+++ b/pkgs/applications/misc/redshift/default.nix
@@ -117,6 +117,7 @@ rec {
       license = licenses.gpl3Plus;
       homepage = "http://jonls.dk/redshift";
       platforms = platforms.unix;
+      mainProgram = "redshift";
       maintainers = with maintainers; [ yana ];
     };
   };
