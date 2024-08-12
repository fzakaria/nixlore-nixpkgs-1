From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] google-chrome: keep using addOpenGLRunpath on 24.05
Date: Mon, 12 Aug 2024 20:27:27 +0000
Message-ID: <334230.patch.81b0e734f18c@nixpkgs.nixlore.dev>
In-Reply-To: <334230@nixpkgs.nixlore.dev>
References: <334230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334230/commits/81b0e734f18c6722b7f6744249577ec63496eb06
X-GitHub-Login: pspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-chrome/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 0dbbe818f71a..28dfa75febdd 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -90,7 +90,7 @@
   libvaSupport ? true,
 
   # For Vulkan support (--enable-features=Vulkan)
-  addDriverRunpath,
+  addOpenGLRunpath,
 }:
 
 let
