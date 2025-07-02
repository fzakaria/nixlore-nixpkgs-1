From: "Elijah M. Immer" <me@eimmer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: add meta.mainProgram
Date: Wed, 02 Jul 2025 05:22:38 +0000
Message-ID: <421685.patch.a15304f9ff28@nixpkgs.nixlore.dev>
In-Reply-To: <421685@nixpkgs.nixlore.dev>
References: <421685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421685/commits/a15304f9ff2826bad6d4370f7dc7b311443ed49c
X-GitHub-Login: elijahimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index aac5c6790550..c1282aaebe32 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -168,5 +168,6 @@ clangStdenv.mkDerivation (finalAttrs: {
       orivej
     ];
     platforms = lib.platforms.linux;
+    mainProgram = "aseprite";
   };
 })
