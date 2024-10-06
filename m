From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] chrony: add vifino to maintainers
Date: Sun, 06 Oct 2024 11:11:47 +0000
Message-ID: <346858.patch.c2b47acbcde7@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/c2b47acbcde7962271a7ee6a3d9d52349420d6cb
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chrony/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
index 39f957b27bb5..cf84ba21f9fb 100644
--- a/pkgs/by-name/ch/chrony/package.nix
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -75,6 +75,7 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       fpletz
       thoughtpolice
+      vifino
     ];
 
     longDescription = ''
