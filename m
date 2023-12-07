From: "thom-cameron" <136716995+thom-cameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river-bsp-layout: init at 1.1.1
Date: Thu, 07 Dec 2023 16:46:11 +0000
Message-ID: <272717.patch.670bddb5a3b7@nixpkgs.nixlore.dev>
In-Reply-To: <272717@nixpkgs.nixlore.dev>
References: <272717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272717/commits/670bddb5a3b7dd88fb3aac969c714d200b0a75cd
X-GitHub-Login: thom-cameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-bsp-layout/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
index e3f680f03339..c3be0c532836 100644
--- a/pkgs/by-name/ri/river-bsp-layout/package.nix
+++ b/pkgs/by-name/ri/river-bsp-layout/package.nix
@@ -1,4 +1,4 @@
-{ 
+{
   lib
   rustPlatform,
   fetchFromGitHub,
