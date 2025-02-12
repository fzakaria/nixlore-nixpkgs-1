From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] fix lib
Date: Wed, 12 Feb 2025 13:47:57 +0000
Message-ID: <381460.patch.f0eef5aa82a9@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/f0eef5aa82a9d1e02f357b7057437ab561a18906
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posting/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index f0886c6a80ca..8ec47662a661 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -107,6 +107,6 @@ in
       description = "Command-line HTTP client";
       homepage = "https://github.com/darrenburns/posting";
       license = licenses.mit;
-      maintainers = [lib.maintainers.blackzeshi];
+      maintainers = [maintainers.blackzeshi];
     };
   }
