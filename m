From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tone: add changelog
Date: Tue, 17 Dec 2024 18:25:16 +0000
Message-ID: <365959.patch.3bdfedf1249e@nixpkgs.nixlore.dev>
In-Reply-To: <365959@nixpkgs.nixlore.dev>
References: <365959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365959/commits/3bdfedf1249ed1384d21e751f17263b47f338b04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d0505cb775cc431f8ff9bb9a2548ae8c930ac7a)
---
 pkgs/by-name/to/tone/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/to/tone/package.nix b/pkgs/by-name/to/tone/package.nix
index 43524f04e1f7..36e8e0b2aa3a 100644
--- a/pkgs/by-name/to/tone/package.nix
+++ b/pkgs/by-name/to/tone/package.nix
@@ -38,6 +38,7 @@ buildDotnetModule rec {
   meta = {
     homepage = "https://github.com/sandreas/tone";
     description = "Cross platform utility to dump and modify audio metadata for a wide variety of formats";
+    changelog = "https://github.com/sandreas/tone/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jvanbruegge ];
     platforms = lib.platforms.linux;
