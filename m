From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] xcp: provide changelog
Date: Thu, 27 Mar 2025 13:53:03 +0000
Message-ID: <393743.patch.2eacd5228dd4@nixpkgs.nixlore.dev>
In-Reply-To: <393743@nixpkgs.nixlore.dev>
References: <393743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393743/commits/2eacd5228dd43bfedef30086e0700ea939e130ee
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xc/xcp/package.nix b/pkgs/by-name/xc/xcp/package.nix
index 4daedb5e2da2..9634e93cc1c4 100644
--- a/pkgs/by-name/xc/xcp/package.nix
+++ b/pkgs/by-name/xc/xcp/package.nix
@@ -38,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Extended cp(1)";
     homepage = "https://github.com/tarka/xcp";
+    changelog = "https://github.com/tarka/xcp/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ lom ];
     mainProgram = "xcp";
