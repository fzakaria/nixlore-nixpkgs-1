From: "Brian Lee" <blee@satstack.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lnd: add maintainer
Date: Wed, 12 Feb 2025 17:45:33 +0000
Message-ID: <381509.patch.8e44f7b61c92@nixpkgs.nixlore.dev>
In-Reply-To: <381509@nixpkgs.nixlore.dev>
References: <381509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381509/commits/8e44f7b61c92f084a6b66cdae7d9fa63c10ebd31
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lnd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ln/lnd/package.nix b/pkgs/by-name/ln/lnd/package.nix
index 21f768dbd32b..94bc7324c870 100644
--- a/pkgs/by-name/ln/lnd/package.nix
+++ b/pkgs/by-name/ln/lnd/package.nix
@@ -46,6 +46,7 @@ buildGoModule rec {
     homepage = "https://github.com/lightningnetwork/lnd";
     license = licenses.mit;
     maintainers = with maintainers; [
+      bleetube
       cypherpunk2140
       prusnak
     ];
