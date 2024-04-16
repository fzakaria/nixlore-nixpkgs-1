From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-clip-persist: add `name-snrl` to maintainers
Date: Tue, 16 Apr 2024 16:35:54 +0000
Message-ID: <304585.patch.cb01675dd197@nixpkgs.nixlore.dev>
In-Reply-To: <304585@nixpkgs.nixlore.dev>
References: <304585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304585/commits/cb01675dd19753f6aaa4d9c7b66e2dc81d2a14b9
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clip-persist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wl-clip-persist/package.nix b/pkgs/by-name/wl/wl-clip-persist/package.nix
index 649b74b65aa7..3612999599df 100644
--- a/pkgs/by-name/wl/wl-clip-persist/package.nix
+++ b/pkgs/by-name/wl/wl-clip-persist/package.nix
@@ -31,6 +31,6 @@ rustPlatform.buildRustPackage rec {
     inherit (wayland.meta) platforms;
     license = licenses.mit;
     mainProgram = "wl-clip-persist";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ name-snrl ];
   };
 }
