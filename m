From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.facmodTS: fixed build
Date: Tue, 23 Apr 2024 14:43:40 +0000
Message-ID: <306297.patch.449bf9c94f0d@nixpkgs.nixlore.dev>
In-Reply-To: <306297@nixpkgs.nixlore.dev>
References: <306297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306297/commits/449bf9c94f0dc5724826abc876a3a79f2e9cec8b
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 507985cd0c4f..2fc4538f96b9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -929,6 +929,7 @@ let
     "connections"
     "csodata"
     "DiceView"
+    "facmodTS"
     "margaret"
     "MSnID"
     "OmnipathR"
