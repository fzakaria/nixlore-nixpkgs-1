From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] k3s: k3s_1_29 -> k3s_1_30
Date: Tue, 14 May 2024 16:26:29 +0000
Message-ID: <311692.patch.1d3356ec27a9@nixpkgs.nixlore.dev>
In-Reply-To: <311692@nixpkgs.nixlore.dev>
References: <311692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311692/commits/1d3356ec27a9e02afd25346ae1a55622702c95c5
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump k3s (latest) alias from k3s_1_29 to k3s_1_30.

https://github.com/k3s-io/k3s/releases/tag/v1.30.0%2Bk3s1

https://github.com/kubernetes/kubernetes/blob/master/CHANGELOG/CHANGELOG-1.30.md#changelog-since-v1290
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7e48a82bb..80e30dbdcd33 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32073,7 +32073,7 @@ with pkgs;
     buildGoModule = buildGo122Module;
     go = go_1_22;
   }) k3s_1_30;
-  k3s = k3s_1_29;
+  k3s = k3s_1_30;
 
   k3sup = callPackage ../applications/networking/cluster/k3sup { };
 
