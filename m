From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] rustc-wasm32: give it a custom pname for stdenv list-of-shame
Date: Tue, 24 Oct 2023 07:06:12 +0000
Message-ID: <263082.patch.1b1cd5d735d2@nixpkgs.nixlore.dev>
In-Reply-To: <263082@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082/commits/1b1cd5d735d28e2b0d82bbbe8a032492e5fb6b15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81c639c0613d..dfe24a7ab9b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16967,6 +16967,7 @@ with pkgs;
       };
     };
   }).overrideAttrs (old: {
+    pname = "rustc-wasm32";
     configureFlags = old.configureFlags ++ ["--set=build.docs=false"];
   });
 
