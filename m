From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.margaret: fixed build
Date: Mon, 22 Apr 2024 18:04:41 +0000
Message-ID: <306073.patch.1eacf90faa96@nixpkgs.nixlore.dev>
In-Reply-To: <306073@nixpkgs.nixlore.dev>
References: <306073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306073/commits/1eacf90faa962281e8d0477a29d3a942913bfd17
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ecc3d2d66b42..4fbcaef2fb5b 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -915,6 +915,7 @@ let
     "connections"
     "csodata"
     "DiceView"
+    "margaret"
     "MSnID"
     "OmnipathR"
     "precommit"
