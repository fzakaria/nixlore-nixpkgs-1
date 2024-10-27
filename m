From: "Udo Sauer" <udo.sauer@bevuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hostmux: add meta.changelog
Date: Sun, 27 Oct 2024 12:16:48 +0000
Message-ID: <351639.patch.6dd2be2e3075@nixpkgs.nixlore.dev>
In-Reply-To: <351639@nixpkgs.nixlore.dev>
References: <351639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351639/commits/6dd2be2e3075a1f8c37f47ce146569e4848aacd2
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hostmux/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
index ac282c9f55ca..405383d648be 100644
--- a/pkgs/tools/misc/hostmux/default.nix
+++ b/pkgs/tools/misc/hostmux/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts";
     homepage = "https://github.com/hukl/hostmux";
+    changelog = "https://github.com/hukl/hostmux/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "hostmux";
     maintainers = with lib.maintainers; [ fernsehmuell ];
