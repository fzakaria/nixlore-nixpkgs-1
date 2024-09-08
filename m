From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/by-name/README.md: use more precise wording on package name
Date: Sun, 08 Sep 2024 07:27:02 +0000
Message-ID: <340452.patch.145fde5e4f42@nixpkgs.nixlore.dev>
In-Reply-To: <340452@nixpkgs.nixlore.dev>
References: <340452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340452/commits/145fde5e4f425ce9b16f28806e594eae7993412d
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 pkgs/by-name/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
index de21371cbffd..6f5970b14286 100644
--- a/pkgs/by-name/README.md
+++ b/pkgs/by-name/README.md
@@ -18,7 +18,7 @@ pkgs
 
 ```
 
-Where `some-package` is the package name and `so` is the lowercased 2-letter prefix of the package name.
+Where `some-package` is the attribute name corresponding to the package, and `so` is the lowercase 2-letter prefix of the attribute name.
 
 The `package.nix` may look like this:
 
