From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-small: drop kvm
Date: Thu, 18 Jan 2024 18:11:37 +0000
Message-ID: <281837.patch.0588a685ee9e@nixpkgs.nixlore.dev>
In-Reply-To: <281837@nixpkgs.nixlore.dev>
References: <281837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281837/commits/0588a685ee9e8ee1f940a103aaab36446b16c136
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the attribute does not exist

(cherry picked from commit 7867ee394513055388418a253f60a8380118befa)
---
 pkgs/top-level/release-small.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/release-small.nix b/pkgs/top-level/release-small.nix
index 3141c5ebb250..30e0c188bb70 100644
--- a/pkgs/top-level/release-small.nix
+++ b/pkgs/top-level/release-small.nix
@@ -66,7 +66,6 @@ with import ./release-lib.nix { inherit supportedSystems nixpkgsArgs; };
   idutils = all;
   inetutils = linux;
   iputils = linux;
-  kvm = linux;
   qemu = linux;
   qemu_kvm = linux;
   lapack-reference = linux;
