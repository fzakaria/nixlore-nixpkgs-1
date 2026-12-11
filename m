From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] spruce: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:43 +0000
Message-ID: <600999.patch.ba309ff38e3b@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/ba309ff38e3bfd5443f72b19c08ac739a381d4d3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spruce/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sp/spruce/package.nix b/pkgs/by-name/sp/spruce/package.nix
index 3a0d08aa6f0c..a7ed941b9566 100644
--- a/pkgs/by-name/sp/spruce/package.nix
+++ b/pkgs/by-name/sp/spruce/package.nix
@@ -17,6 +17,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "BOSH template merge tool";
     mainProgram = "spruce";
