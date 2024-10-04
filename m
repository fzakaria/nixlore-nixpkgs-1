From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] msolve: add meta.changelog
Date: Fri, 04 Oct 2024 18:24:56 +0000
Message-ID: <346488.patch.c2a557fd816f@nixpkgs.nixlore.dev>
In-Reply-To: <346488@nixpkgs.nixlore.dev>
References: <346488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346488/commits/c2a557fd816fabd369bdb12a6b9cf6f93fbd115f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msolve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ms/msolve/package.nix b/pkgs/by-name/ms/msolve/package.nix
index 45b7b0f62015..b4e43dbe5cfc 100644
--- a/pkgs/by-name/ms/msolve/package.nix
+++ b/pkgs/by-name/ms/msolve/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for polynomial system solving through algebraic methods";
     mainProgram = "msolve";
     homepage = "https://msolve.lip6.fr";
+    changelog = "https://github.com/algebraic-solving/msolve/releases/tag/${finalAttrs.src.rev}";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ wegank ];
     platforms = platforms.unix;
