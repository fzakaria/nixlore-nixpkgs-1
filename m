From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] pulumi: add tie as maintainer
Date: Sun, 16 Feb 2025 15:44:12 +0000
Message-ID: <382594.patch.1d575e19e400@nixpkgs.nixlore.dev>
In-Reply-To: <382594@nixpkgs.nixlore.dev>
References: <382594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382594/commits/1d575e19e4003f7f972a50719d298d0dfc84096a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulumi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
index a59203394e66..31b7a8659c99 100644
--- a/pkgs/by-name/pu/pulumi/package.nix
+++ b/pkgs/by-name/pu/pulumi/package.nix
@@ -155,6 +155,7 @@ buildGo122Module rec {
     maintainers = with maintainers; [
       trundle
       veehaitch
+      tie
     ];
   };
 }
