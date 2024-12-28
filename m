From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.orthGS: fixed build
Date: Sat, 28 Dec 2024 23:16:54 +0000
Message-ID: <368947.patch.5a3237d176fd@nixpkgs.nixlore.dev>
In-Reply-To: <368947@nixpkgs.nixlore.dev>
References: <368947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368947/commits/5a3237d176fd8e063925b95564b43ac8fdbbdfd0
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 47583da1f554..ec122cc4f3bc 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -907,6 +907,7 @@ let
     "margaret"
     "MSnID"
     "OmnipathR"
+    "orthGS"
     "precommit"
     "protGear"
     "PCRA"
