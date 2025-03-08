From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcpelauncher-client: add phanirithvij to maintainers
Date: Sat, 08 Mar 2025 15:54:47 +0000
Message-ID: <388240.patch.4e8c49719b2c@nixpkgs.nixlore.dev>
In-Reply-To: <388240@nixpkgs.nixlore.dev>
References: <388240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388240/commits/4e8c49719b2c632f2d19ad2d5318abedf085c943
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcpelauncher-client/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 0c2efbb4a994..df67e45577c5 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -109,6 +109,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aleksana
       morxemplum
+      phanirithvij
     ];
     mainProgram = "mcpelauncher-client";
     platforms = lib.platforms.unix;
