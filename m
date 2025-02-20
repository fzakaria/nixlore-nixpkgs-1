From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] heroic: add pciutils to FHS env
Date: Thu, 20 Feb 2025 05:33:05 +0000
Message-ID: <383560.patch.859a89b43605@nixpkgs.nixlore.dev>
In-Reply-To: <383560@nixpkgs.nixlore.dev>
References: <383560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383560/commits/859a89b436058ff03fe6632f4e8d0be6c0850313
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heroic uses lspci to get GPU information.
---
 pkgs/games/heroic/fhsenv.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index fb1b633d22b2..25c9bf3c100f 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -31,6 +31,7 @@ buildFHSEnv {
       nettools
       opencl-headers
       p7zip
+      pciutils
       perl
       psmisc
       python3
