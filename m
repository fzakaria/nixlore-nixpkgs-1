From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trezor-suite: 24.12.3 -> 25.1.2
Date: Thu, 23 Jan 2025 03:15:23 +0000
Message-ID: <375991.patch.075a0b3f4b27@nixpkgs.nixlore.dev>
In-Reply-To: <375991@nixpkgs.nixlore.dev>
References: <375991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375991/commits/075a0b3f4b27ec96252d86c11aa6db39a0195c09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trezor-suite/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trezor-suite/package.nix b/pkgs/by-name/tr/trezor-suite/package.nix
index c40e1ec54a5a..1e39be476175 100644
--- a/pkgs/by-name/tr/trezor-suite/package.nix
+++ b/pkgs/by-name/tr/trezor-suite/package.nix
@@ -9,7 +9,7 @@
 
 let
   pname = "trezor-suite";
-  version = "24.12.3";
+  version = "25.1.2";
 
   suffix =
     {
@@ -24,7 +24,7 @@ let
       {
         # curl -Lfs https://github.com/trezor/trezor-suite/releases/download/v${version}/latest-linux{-arm64,}.yml | grep ^sha512 | sed 's/: /-/'
         aarch64-linux = "sha512-erNWQTaj/WWoqy3TO7wb+ijQkwXjqfCjqvQN6/9gCVjbHswURWHX36P0rJg9vuQu6odi5EKtooDusIxjIUkQzA==";
-        x86_64-linux = "sha512-Zd+Ou3YUymlKr5lOTdWEZVdCbz3cIJx3Ho65AGDUXkNXfOrCc0v9faE8Np/9TkpJDWWqjjUoTJkkvsbapiMOOQ==";
+        x86_64-linux = "sha512-BP8rCOzgeuDzyVhi4NFkuMpo1hP/Om6vPsZjXValFbwPTULxNKa+J7kVYjYOFzRvhqV5mOvmdu5a/3OJ/qSOIQ==";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
