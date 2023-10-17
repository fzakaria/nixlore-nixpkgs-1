From: "Cole Mickens" <cole.mickens@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.unstable: 2.17 -> 2.18.1
Date: Tue, 17 Oct 2023 11:52:04 +0000
Message-ID: <261627.patch.4f0b4199e764@nixpkgs.nixlore.dev>
In-Reply-To: <261627@nixpkgs.nixlore.dev>
References: <261627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261627/commits/4f0b4199e764b934b99c4b1b51d5d030b469c922
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 6a2b2948ff95..0a13ff85fce9 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -215,7 +215,7 @@ in lib.makeExtensible (self: ({
 
   stable = self.nix_2_17;
 
-  unstable = self.stable;
+  unstable = self.nix_2_18;
 } // lib.optionalAttrs config.allowAliases {
   nix_2_4 = throw "nixVersions.nix_2_4 has been removed";
 
