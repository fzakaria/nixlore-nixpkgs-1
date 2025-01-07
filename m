From: "Will Leinweber" <will@bitfission.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bat-extras: mark as broken due to bat v0.25.0 changes
Date: Tue, 07 Jan 2025 20:36:50 +0000
Message-ID: <371913.patch.cafe15ecec61@nixpkgs.nixlore.dev>
In-Reply-To: <371913@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913/commits/cafe15ecec6177fdc1525a39baa9f63c0a433f8f
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
index fa2dd823ec8b..b831aa86edca 100644
--- a/pkgs/tools/misc/bat-extras/default.nix
+++ b/pkgs/tools/misc/bat-extras/default.nix
@@ -103,6 +103,7 @@ let
       license = with licenses; [ mit ];
       maintainers = with maintainers; [ bbigras ];
       platforms = platforms.all;
+      broken = true;
     };
   };
   script =
