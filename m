From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] cloudfoundry-cli: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:06 +0000
Message-ID: <601020.patch.97ee06cda8aa@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/97ee06cda8aaf6c19cae51f06311dde37b956ef4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203906.xo_sL8r5_UyqSRxrCDzIseNd2vpiCXyfI-H6UWupidI@z>

---
 pkgs/by-name/cl/cloudfoundry-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
index 510873ebfe43..193eff6e237a 100644
--- a/pkgs/by-name/cl/cloudfoundry-cli/package.nix
+++ b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
@@ -21,6 +21,7 @@ buildGoModule (finalAttrs: {
     sha256 = "sha256-ovGOHIXfSK9BmJiNAhJXn0ulnG7rVjNdhyeeeneMcH0=";
   };
   vendorHash = "sha256-bVGOhjXxwHS1uNKCA1cJ/jL5mwpF3tDzvf/KYuXICqA=";
+  __structuredAttrs = true;
 
   subPackages = [ "." ];
 
