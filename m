From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ionhash: mark as broken
Date: Wed, 05 Jun 2024 10:51:31 +0000
Message-ID: <317415.patch.c0759dcadfbe@nixpkgs.nixlore.dev>
In-Reply-To: <317415@nixpkgs.nixlore.dev>
References: <317415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317415/commits/c0759dcadfbee51600f0f8c06f877a9e2706cf1a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa5be78c39c05b76cd0c4ae5fcb59b9c5c1d91cc)
---
 pkgs/development/python-modules/ionhash/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ionhash/default.nix b/pkgs/development/python-modules/ionhash/default.nix
index 5ccb6a652904..8d99e24101f3 100644
--- a/pkgs/development/python-modules/ionhash/default.nix
+++ b/pkgs/development/python-modules/ionhash/default.nix
@@ -46,5 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/amzn/ion-hash-python";
     license = licenses.asl20;
     maintainers = [ maintainers.terlar ];
+    broken = true; # last successful build 2023-09-28
   };
 }
