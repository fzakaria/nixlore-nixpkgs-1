From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] slskd: add getchoo as maintainer
Date: Fri, 27 Sep 2024 22:08:26 +0000
Message-ID: <344958.patch.02464bd41459@nixpkgs.nixlore.dev>
In-Reply-To: <344958@nixpkgs.nixlore.dev>
References: <344958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344958/commits/02464bd414598482d356902e758bd544a74fb951
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slskd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index 3e3148fc656e..804828c5c415 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -68,6 +68,7 @@ buildDotnetModule rec {
     maintainers = with lib.maintainers; [
       ppom
       melvyn2
+      getchoo
     ];
     mainProgram = "slskd";
     platforms = lib.platforms.linux;
