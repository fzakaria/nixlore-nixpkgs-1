From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/OWNERS: make `ci/` rule recursive
Date: Thu, 08 May 2025 07:46:43 +0000
Message-ID: <405153.patch.cafb661cb55e@nixpkgs.nixlore.dev>
In-Reply-To: <405153@nixpkgs.nixlore.dev>
References: <405153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405153/commits/cafb661cb55e1e765e743c0ffc1279cb8c8c97af
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [0] for context. Before this change, @NixOS/Security et al. would
only get pinged if a change was done one level deep in the `ci`
subdirectory, but adding a trailing `/` should make it recursive [1] [2].

[0]: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2840737663
[1]: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-code-owners#codeowners-syntax
[2]: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2840785444
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 13b5c0ac4f0a..d0a883fc6801 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -19,7 +19,7 @@
 /.github/workflows/check-nix-format.yml @infinisil @wolfgangwalther
 /.github/workflows/codeowners-v2.yml    @infinisil @wolfgangwalther
 /.github/workflows/nixpkgs-vet.yml      @infinisil @philiptaron @wolfgangwalther
-/ci                                     @infinisil @philiptaron @NixOS/Security @wolfgangwalther
+/ci/                                    @infinisil @philiptaron @NixOS/Security @wolfgangwalther
 /ci/OWNERS                              @infinisil @philiptaron
 
 # Development support
