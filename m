From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k9s: add devusb to maintainers
Date: Sun, 18 May 2025 23:03:17 +0000
Message-ID: <408543.patch.6186ef38a017@nixpkgs.nixlore.dev>
In-Reply-To: <408543@nixpkgs.nixlore.dev>
References: <408543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408543/commits/6186ef38a017e7ffca0502ec254bb41aade70661
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/k9/k9s/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 0248406bdaa0..65fe7bbd0b97 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -75,6 +75,7 @@ buildGoModule rec {
       markus1189
       bryanasdev000
       qjoly
+      devusb
     ];
   };
 }
