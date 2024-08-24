From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gromacs: set mainProgram
Date: Sat, 24 Aug 2024 07:24:30 +0000
Message-ID: <336968.patch.383f196584bf@nixpkgs.nixlore.dev>
In-Reply-To: <336968@nixpkgs.nixlore.dev>
References: <336968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336968/commits/383f196584bf494d935e810700c8d4e02751c0c9
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/molecular-dynamics/gromacs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index 6531002ceb31..9425d82a7eef 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -146,5 +146,6 @@ in stdenv.mkDerivation rec {
     '';
     platforms = platforms.unix;
     maintainers = with maintainers; [ sheepforce markuskowa ];
+    mainProgram = "gmx";
   };
 }
