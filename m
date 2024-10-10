From: =?utf-8?q?Florent_Ulv=C3=A9?= <florent.ulve@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixfmt
Date: Thu, 10 Oct 2024 18:45:01 +0000
Message-ID: <347782.patch.3c54a259b07a@nixpkgs.nixlore.dev>
In-Reply-To: <347782@nixpkgs.nixlore.dev>
References: <347782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347782/commits/3c54a259b07ae4f5ad9b39ce669c287ed8010085
X-GitHub-Login: florentulve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/podlet/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/podlet/default.nix b/pkgs/applications/virtualization/podlet/default.nix
index 8e2e21cdd39c..51c0983b2f9b 100644
--- a/pkgs/applications/virtualization/podlet/default.nix
+++ b/pkgs/applications/virtualization/podlet/default.nix
@@ -14,7 +14,8 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-0V2DTpEjDgo+NQHw1d01g24zi6u1PxS4jB8LPfC6MP0=";
 
   meta = {
-    description = "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
+    description =
+      "Podlet generates Podman Quadlet files from a Podman command, compose file, or existing object.";
     homepage = "https://github.com/containers/podlet";
     license = lib.licenses.mpl20;
     maintainers = [ ];
