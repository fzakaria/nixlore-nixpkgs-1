From: "ardishco-the-great" <ardishco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vinegar: added overrideAttrs comment back (minor change)
Date: Fri, 16 Feb 2024 12:15:29 +0000
Message-ID: <289265.patch.1c1537139301@nixpkgs.nixlore.dev>
In-Reply-To: <289265@nixpkgs.nixlore.dev>
References: <289265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289265/commits/1c153713930102fab49d67135a3b337327024fc5
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 9873d6b5d187..19dd30209443 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -12,6 +12,7 @@
 , fetchpatch
 }:
 let
+  # wine-staging doesn't support overrideAttrs for now
   wine = wine64Packages.staging.overrideDerivation (oldAttrs: {
     patches =
       (oldAttrs.patches or [])
