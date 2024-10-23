From: =?utf-8?q?David_S=C3=A1nchez?= <davidslt+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] fix: lowercase maintainer name
Date: Wed, 23 Oct 2024 21:35:11 +0000
Message-ID: <350795.patch.5453c8b7f8e3@nixpkgs.nixlore.dev>
In-Reply-To: <350795@nixpkgs.nixlore.dev>
References: <350795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350795/commits/5453c8b7f8e361bc2bbf63587c938a2f3d02ddc2
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-collector-builder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
index 2559f8783c03..320db907e317 100644
--- a/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
+++ b/pkgs/by-name/op/opentelemetry-collector-builder/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
     homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";
     changelog = "https://github.com/open-telemetry/opentelemetry-collector/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ DavSanchez ];
+    maintainers = with lib.maintainers; [ davsanchez ];
     mainProgram = "ocb";
   };
 }
