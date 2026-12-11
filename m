From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] chamber: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:04 +0000
Message-ID: <601020.patch.ea4cfb877525@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/ea4cfb8775259c51eb608fb9f72e5288af3262fb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203904.urkLQsM3rSlXkWkC4xvcPAyL12DCtnG5xEq-r-guk5I@z>

---
 pkgs/by-name/ch/chamber/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/chamber/package.nix b/pkgs/by-name/ch/chamber/package.nix
index 3e344f91ea27..498765fcfde6 100644
--- a/pkgs/by-name/ch/chamber/package.nix
+++ b/pkgs/by-name/ch/chamber/package.nix
@@ -18,6 +18,7 @@ buildGoModule (finalAttrs: {
   env.CGO_ENABLED = 0;
 
   vendorHash = "sha256-Yin8hNavlcANY8ynmzceLVHUfgk/MbH9Xx9MfW12E+0=";
+  __structuredAttrs = true;
 
   ldflags = [
     "-s"
