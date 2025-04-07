From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jd-diff-patch: add juliusfreudenberger as maintainer
Date: Mon, 07 Apr 2025 10:59:25 +0000
Message-ID: <396797.patch.6893aa3cae43@nixpkgs.nixlore.dev>
In-Reply-To: <396797@nixpkgs.nixlore.dev>
References: <396797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396797/commits/6893aa3cae43ee5ff609f342b3d9ae21fa140534
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jd/jd-diff-patch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jd/jd-diff-patch/package.nix b/pkgs/by-name/jd/jd-diff-patch/package.nix
index 51642511f336..cab70e23f7e6 100644
--- a/pkgs/by-name/jd/jd-diff-patch/package.nix
+++ b/pkgs/by-name/jd/jd-diff-patch/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       bryanasdev000
+      juliusfreudenberger
     ];
     mainProgram = "jd";
   };
