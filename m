From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OWNERS: add cuda-maintainers
Date: Mon, 12 May 2025 23:04:09 +0000
Message-ID: <406605.patch.918bbc36dd6c@nixpkgs.nixlore.dev>
In-Reply-To: <406605@nixpkgs.nixlore.dev>
References: <406605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406605/commits/918bbc36dd6c49da1df41ee92b6dc681cf44664a
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 85882a2a8fc6..047a5ee804b4 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -171,6 +171,11 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /pkgs/top-level/python-packages.nix                     @natsukium
 /pkgs/top-level/release-python.nix                      @natsukium
 
+# CUDA
+/pkgs/top-level/cuda-packages.nix             @NixOS/cuda-maintainers
+/pkgs/top-level/release-cuda.nix              @NixOS/cuda-maintainers
+/pkgs/development/cuda-modules                @NixOS/cuda-maintainers
+
 # Haskell
 /doc/languages-frameworks/haskell.section.md  @sternenseemann @maralorn @wolfgangwalther
 /maintainers/scripts/haskell                  @sternenseemann @maralorn @wolfgangwalther
