From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] tone: add changelog
Date: Wed, 11 Dec 2024 19:24:12 +0000
Message-ID: <364325.patch.4d0505cb775c@nixpkgs.nixlore.dev>
In-Reply-To: <364325@nixpkgs.nixlore.dev>
References: <364325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364325/commits/4d0505cb775cc431f8ff9bb9a2548ae8c930ac7a
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
