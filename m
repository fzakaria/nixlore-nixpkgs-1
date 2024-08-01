From: "redyf" <mateusalvespereira7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] superfile: add redyf as maintainer
Date: Thu, 01 Aug 2024 19:42:39 +0000
Message-ID: <331591.patch.4b0746388bff@nixpkgs.nixlore.dev>
In-Reply-To: <331591@nixpkgs.nixlore.dev>
References: <331591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331591/commits/4b0746388bffded10c132a04388ce02356a054f6
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 446095774d41..9bb594a3751e 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     homepage = "https://github.com/yorukot/superfile";
     changelog = "https://github.com/yorukot/superfile/blob/${src.rev}/changelog.md";
     license = licenses.mit;
-    maintainers = with maintainers; [momeemt];
+    maintainers = with maintainers; [momeemt redyf];
     mainProgram = "superfile";
   };
 }
