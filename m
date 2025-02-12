From: "blackzeshi" <105582686+zeshi09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] review's fixes
Date: Wed, 12 Feb 2025 13:48:00 +0000
Message-ID: <381460.patch.3f20a754d76e@nixpkgs.nixlore.dev>
In-Reply-To: <381460@nixpkgs.nixlore.dev>
References: <381460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381460/commits/3f20a754d76e849f910401f1f5f8921a02e0a5f5
X-GitHub-Login: zeshi09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posting/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posting/default.nix b/pkgs/development/python-modules/posting/default.nix
index e4a7c22fba79..abe54002cea5 100644
--- a/pkgs/development/python-modules/posting/default.nix
+++ b/pkgs/development/python-modules/posting/default.nix
@@ -126,7 +126,7 @@ in
     meta = {
       description = "Command-line HTTP client";
       homepage = "https://github.com/darrenburns/posting";
-      license = licenses.mit;
-      maintainers = [maintainers.blackzeshi];
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.blackzeshi ];
     };
   }
