From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-errorlint: Add myself as maintainer
Date: Wed, 02 Jul 2025 16:46:43 +0000
Message-ID: <421843.patch.eefac55ab692@nixpkgs.nixlore.dev>
In-Reply-To: <421843@nixpkgs.nixlore.dev>
References: <421843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421843/commits/eefac55ab6928f3bc5f64844e05b1836dfe56163
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-errorlint/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-errorlint/package.nix b/pkgs/by-name/go/go-errorlint/package.nix
index f38864d746c2..68d6c81495b8 100644
--- a/pkgs/by-name/go/go-errorlint/package.nix
+++ b/pkgs/by-name/go/go-errorlint/package.nix
@@ -29,7 +29,10 @@ buildGoModule rec {
     homepage = "https://github.com/polyfloyd/go-errorlint";
     changelog = "https://github.com/polyfloyd/go-errorlint/blob/${src.rev}/CHANGELOG.md";
     license = licenses.mit;
-    maintainers = with maintainers; [ meain ];
+    maintainers = with maintainers; [
+      meain
+      polyfloyd
+    ];
     mainProgram = "go-errorlint";
   };
 }
