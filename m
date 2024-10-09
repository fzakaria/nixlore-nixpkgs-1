From: "Natsu Kagami" <nki@nkagami.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala{,-next}: add meta.mainProgram
Date: Wed, 09 Oct 2024 10:09:45 +0000
Message-ID: <347455.patch.fd1e99e57e93@nixpkgs.nixlore.dev>
In-Reply-To: <347455@nixpkgs.nixlore.dev>
References: <347455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347455/commits/fd1e99e57e9388b5d5869d1541b5635418022a7e
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/bare.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/scala/bare.nix b/pkgs/development/compilers/scala/bare.nix
index 684537e160c7..2588e3fd5aaf 100644
--- a/pkgs/development/compilers/scala/bare.nix
+++ b/pkgs/development/compilers/scala/bare.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://scala-lang.org/";
     license = licenses.asl20;
     platforms = platforms.all;
+    mainProgram = "scala";
     maintainers = with maintainers; [
       karolchmist
       virusdave
