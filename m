From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soju: remove jtbx from meta.maintainers
Date: Fri, 06 Jun 2025 22:36:34 +0000
Message-ID: <414602.patch.9d0f4b82ff2c@nixpkgs.nixlore.dev>
In-Reply-To: <414602@nixpkgs.nixlore.dev>
References: <414602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414602/commits/9d0f4b82ff2c0472dc6929fc40cddc5a54c1e0b2
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soju/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/so/soju/package.nix b/pkgs/by-name/so/soju/package.nix
index 8f8bc8458959..1b5af7fb121d 100644
--- a/pkgs/by-name/so/soju/package.nix
+++ b/pkgs/by-name/so/soju/package.nix
@@ -60,7 +60,6 @@ buildGoModule rec {
     maintainers = with maintainers; [
       azahi
       malte-v
-      jtbx
     ];
     mainProgram = "sojuctl";
   };
