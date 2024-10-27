From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] factorio: note that credentials will be world-readable in help msg
Date: Sun, 27 Oct 2024 03:36:57 +0000
Message-ID: <351555.patch.5c358db5d7c6@nixpkgs.nixlore.dev>
In-Reply-To: <351555@nixpkgs.nixlore.dev>
References: <351555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351555/commits/5c358db5d7c6c4db806543becce9026b7df9c5a6
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/factorio/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 665c9b729c38..917c7a2bfb3a 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -48,10 +48,12 @@ let
       Please ensure you have set the username and token with config.nix, or
       /etc/nix/nixpkgs-config.nix if on NixOS.
 
-      Your token can be seen at https://factorio.com/profile (after logging in). It is
-      not as sensitive as your password, but should still be safeguarded. There is a
-      link on that page to revoke/invalidate the token, if you believe it has been
-      leaked or wish to take precautions.
+      Your token can be seen at https://factorio.com/profile (after logging in).
+      Beware this will add the credentials to the Nix store, which is
+      world-readable on the local machine. It is not as sensitive as your
+      password, but should still be safeguarded. There is a link on that page to
+      revoke/invalidate the token, if you believe it has been leaked or wish to
+      take precautions.
 
       Example:
       {
