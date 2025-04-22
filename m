From: "ed9w2in6" <22890124+ed9w2in6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dysk: platform meta declare linux support only
Date: Tue, 22 Apr 2025 12:41:58 +0000
Message-ID: <400833.patch.25eeaba8a150@nixpkgs.nixlore.dev>
In-Reply-To: <400833@nixpkgs.nixlore.dev>
References: <400833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400833/commits/25eeaba8a150d18460e0165a3f92c1c67f6f0384
X-GitHub-Login: ed9w2in6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dysk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 4425ee65be01..ec2f05a4743c 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -38,5 +38,6 @@ rustPlatform.buildRustPackage rec {
       koral
     ];
     mainProgram = "dysk";
+    platforms = platforms.linux;
   };
 }
