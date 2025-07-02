From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k9s: add devusb to maintainers
Date: Wed, 02 Jul 2025 12:17:21 +0000
Message-ID: <421770.patch.bf67e85cf24c@nixpkgs.nixlore.dev>
In-Reply-To: <421770@nixpkgs.nixlore.dev>
References: <421770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421770/commits/bf67e85cf24c9be7578fda493b216abceb5d6a48
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6186ef38a017e7ffca0502ec254bb41aade70661)
---
 pkgs/by-name/k9/k9s/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 199fa6186ae3..114898d3c0a2 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -75,6 +75,7 @@ buildGoModule rec {
       markus1189
       bryanasdev000
       qjoly
+      devusb
       ryan4yin
     ];
   };
