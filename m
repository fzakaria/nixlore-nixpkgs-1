From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] git: add me-and as maintainer
Date: Tue, 17 Jun 2025 12:00:44 +0000
Message-ID: <417515.patch.fa8a4789839b@nixpkgs.nixlore.dev>
In-Reply-To: <417515@nixpkgs.nixlore.dev>
References: <417515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417515/commits/fa8a4789839b5379063bc484b39eed58984fd5b0
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/git/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index b1e74aa96b58..594ea934debc 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -573,6 +573,7 @@ stdenv.mkDerivation (finalAttrs: {
       wmertens
       globin
       kashw2
+      me-and
     ];
     mainProgram = "git";
   };
