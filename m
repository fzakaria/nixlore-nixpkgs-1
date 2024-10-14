From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] module.nix aktualisieren
Date: Mon, 14 Oct 2024 13:59:54 +0000
Message-ID: <348537.patch.080ec112c58b@nixpkgs.nixlore.dev>
In-Reply-To: <348537@nixpkgs.nixlore.dev>
References: <348537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348537/commits/080ec112c58bcdcfabc56af251d54c7f0b7baccc
X-GitHub-Login: yuanwang-wf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 pkgs/build-support/go/module.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 23b76bba8ea6..82bef8d819d2 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -15,7 +15,7 @@
 , modRoot ? "./"
 
   # The SRI hash of the vendored dependencies.
-  # If `vendorHash` is `nulL`, no dependencies are fetched and
+  # If `vendorHash` is `null`, no dependencies are fetched and
   # the build relies on the vendor folder within the source.
 , vendorHash ? throw (
     if args'?vendorSha256 then
