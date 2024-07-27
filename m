From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/direnv: add gerg-l to maintainers
Date: Sat, 27 Jul 2024 20:10:14 +0000
Message-ID: <330498.patch.9183b7d82b45@nixpkgs.nixlore.dev>
In-Reply-To: <330498@nixpkgs.nixlore.dev>
References: <330498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330498/commits/9183b7d82b45d9bead4e7656b73ebbf3873bad55
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/direnv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
index e7956e1b4bd6..8b2b6f7aa95a 100644
--- a/nixos/modules/programs/direnv.nix
+++ b/nixos/modules/programs/direnv.nix
@@ -149,4 +149,5 @@ in
       };
     };
   };
+  meta.maintainers = with lib.maintainers; [ gerg-l ];
 }
