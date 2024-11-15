From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boost: 1.81 -> 1.86
Date: Fri, 15 Nov 2024 08:33:20 +0000
Message-ID: <356102.patch.3aeb9755e933@nixpkgs.nixlore.dev>
In-Reply-To: <356102@nixpkgs.nixlore.dev>
References: <356102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356102/commits/3aeb9755e933c27809782891cfbed1660894123e
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffb4731bc4ab..3cde2fd436e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18967,7 +18967,7 @@ with pkgs;
     boost186
   ;
 
-  boost = boost181;
+  boost = boost186;
 
   bosh-cli = callPackage ../applications/networking/cluster/bosh-cli { };
 
