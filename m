From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.pannotator: fixed build
Date: Mon, 03 Mar 2025 18:26:56 +0000
Message-ID: <386796.patch.024885b2e82e@nixpkgs.nixlore.dev>
In-Reply-To: <386796@nixpkgs.nixlore.dev>
References: <386796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386796/commits/024885b2e82e204ec8c53623aa874980571530a0
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 615ddf5e866c..dd37051ef3c0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -909,6 +909,7 @@ let
     "MSnID"
     "OmnipathR"
     "orthGS"
+    "pannotator"
     "precommit"
     "protGear"
     "PCRA"
