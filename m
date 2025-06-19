From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libargon2: fix typo
Date: Thu, 19 Jun 2025 14:36:46 +0000
Message-ID: <418174.patch.6221d54f296f@nixpkgs.nixlore.dev>
In-Reply-To: <418174@nixpkgs.nixlore.dev>
References: <418174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418174/commits/6221d54f296fe764796b07326b742df66b52e5fc
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libargon2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libargon2/package.nix b/pkgs/by-name/li/libargon2/package.nix
index 0dbedc23577c..a20ce5692463 100644
--- a/pkgs/by-name/li/libargon2/package.nix
+++ b/pkgs/by-name/li/libargon2/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Key derivation function that was selected as the winner of the Password Hashing Competition in July 2015";
     longDescription = ''
-      A password-hashing function created by by Alex Biryukov, Daniel Dinu, and
+      A password-hashing function created by Alex Biryukov, Daniel Dinu, and
       Dmitry Khovratovich. Argon2 was declared the winner of the Password
       Hashing Competition (PHC). There were 24 submissions and 9 finalists.
       Catena, Lyra2, Makwa and yescrypt were given special recognition. The PHC
