From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cpptrace: use tag instead of rev
Date: Mon, 23 Dec 2024 11:22:58 +0000
Message-ID: <367612.patch.3bacaea52cbd@nixpkgs.nixlore.dev>
In-Reply-To: <367612@nixpkgs.nixlore.dev>
References: <367612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367612/commits/3bacaea52cbde421579a018ceb71f66a8773d99b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpptrace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpptrace/package.nix b/pkgs/by-name/cp/cpptrace/package.nix
index 2936bee7953c..f7c7685421a8 100644
--- a/pkgs/by-name/cp/cpptrace/package.nix
+++ b/pkgs/by-name/cp/cpptrace/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "jeremy-rifkin";
     repo = "cpptrace";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zjPxPtq+OQ104sJoeBD3jpMV9gV57FSHEJS4W6SF8GM=";
   };
 
