From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-mail: 0.11.6-unstable-2025-02-04 -> 0.11.6
Date: Sun, 23 Feb 2025 07:35:43 +0000
Message-ID: <384448.patch.b251065c6429@nixpkgs.nixlore.dev>
In-Reply-To: <384448@nixpkgs.nixlore.dev>
References: <384448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384448/commits/b251065c64292c291a620a70f1571cf51573397a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-mail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
index 6745c432e1f8..e8736366b9cb 100644
--- a/pkgs/by-name/st/stalwart-mail/package.nix
+++ b/pkgs/by-name/st/stalwart-mail/package.nix
@@ -19,7 +19,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "stalwart-mail";
-  version = "0.11.6-unstable-2025-02-04";
+  version = "0.11.6";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
