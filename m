From: "Mikael Fangel" <34864484+MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fantomas: 6.3.0 -> 6.3.1
Date: Tue, 02 Apr 2024 09:57:25 +0000
Message-ID: <300919.patch.0e2fe683ffea@nixpkgs.nixlore.dev>
In-Reply-To: <300919@nixpkgs.nixlore.dev>
References: <300919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300919/commits/0e2fe683ffea5c45fd7e0a48f94f0d2a6dc0e478
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fantomas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fantomas/package.nix b/pkgs/by-name/fa/fantomas/package.nix
index cbf8ba89dd38..379d24b6dbbd 100644
--- a/pkgs/by-name/fa/fantomas/package.nix
+++ b/pkgs/by-name/fa/fantomas/package.nix
@@ -2,9 +2,9 @@
 
 buildDotnetGlobalTool {
   pname = "fantomas";
-  version = "6.3.0";
+  version = "6.3.1";
 
-  nugetSha256 = "sha256-PWiyzkiDL8LBE/fwClS0d6PrE0D5pKYYZiMDZmyk9Y0=";
+  nugetSha256 = "sha256-mPuY2OwVK6dLtI+L8SIK5i7545VQ0ChhUPdQwBlvcE4=";
 
   meta = with lib; {
     description = "F# source code formatter";
