From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] az-pim-cli: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:03 +0000
Message-ID: <601020.patch.86476a5a6847@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/86476a5a684752215b6ef238ea0e8826c5322a4e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203903.5MQ61RNGQFkCoTle3Rj8DoBR73r5UvoEQgXGvuitDe8@z>

---
 pkgs/by-name/az/az-pim-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/az-pim-cli/package.nix b/pkgs/by-name/az/az-pim-cli/package.nix
index c094530e5fd3..877a533b9ac3 100644
--- a/pkgs/by-name/az/az-pim-cli/package.nix
+++ b/pkgs/by-name/az/az-pim-cli/package.nix
@@ -25,6 +25,7 @@ buildGoModule (finalAttrs: {
   ];
 
   vendorHash = "sha256-+CV4Cbpgcp9zjBo9f8UjrOvp7hrEUS+r+lGVJ/uGdes=";
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     installShellFiles
