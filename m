From: "not_leader" <73873702+Not-Leader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] qpakman: remove package definition in all-packages.nix
Date: Fri, 05 Apr 2024 16:19:58 +0000
Message-ID: <301876.patch.7d967cb94386@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876/commits/7d967cb94386c366d2166ea8723358effe497190
X-GitHub-Login: not-leader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f5e7af3e5d1..f9f1dbba2960 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37496,8 +37496,6 @@ with pkgs;
 
   pysolfc = python3Packages.callPackage ../games/pysolfc { };
 
-  qpakman = callPackage ../by-name/qp/qpakman/package.nix { };
-  
   qq = callPackage ../applications/networking/instant-messengers/qq { };
 
   qqwing = callPackage ../games/qqwing { };
