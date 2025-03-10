From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] i3-swap-focus: init at 0.4.5
Date: Mon, 10 Mar 2025 10:06:53 +0000
Message-ID: <388654.patch.fabed032d049@nixpkgs.nixlore.dev>
In-Reply-To: <388654@nixpkgs.nixlore.dev>
References: <388654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388654/commits/fabed032d0495998741d44911f63fe588fef6a41
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/i3/i3-swap-focus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-swap-focus/package.nix b/pkgs/by-name/i3/i3-swap-focus/package.nix
index 9d868666415d..3211798f2e57 100644
--- a/pkgs/by-name/i3/i3-swap-focus/package.nix
+++ b/pkgs/by-name/i3/i3-swap-focus/package.nix
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "olivierlemoal";
     repo = "i3-swap-focus";
-    rev = version;
+    tag = version;
     hash = "sha256-pSbwOqpK6RBpFfoMH/gl/7rNshNEpOgR6vQ022upl2Q=";
   };
 
