From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dae: add luochen1990 to maintainers
Date: Sat, 28 Sep 2024 00:30:04 +0000
Message-ID: <344980.patch.a14f9808a8f9@nixpkgs.nixlore.dev>
In-Reply-To: <344980@nixpkgs.nixlore.dev>
References: <344980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344980/commits/a14f9808a8f938e24ea1f80519f48dc290e9135d
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dae/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
index dce001decfab..e67a54dfe209 100644
--- a/pkgs/tools/networking/dae/default.nix
+++ b/pkgs/tools/networking/dae/default.nix
@@ -63,6 +63,7 @@ buildGoModule rec {
     maintainers = with maintainers; [
       oluceps
       pokon548
+      luochen1990
     ];
     platforms = platforms.linux;
     mainProgram = "dae";
