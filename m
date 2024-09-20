From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/modules/nixpkgs: Add roberth to meta.maintainers
Date: Fri, 20 Sep 2024 11:20:26 +0000
Message-ID: <343243.patch.cd559d2b4cae@nixpkgs.nixlore.dev>
In-Reply-To: <343243@nixpkgs.nixlore.dev>
References: <343243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343243/commits/cd559d2b4cae8337c44e0a3f6852eb4667008745
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and CODEOWNERS
---
 .github/CODEOWNERS             | 1 +
 nixos/modules/misc/nixpkgs.nix | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index ee0d0a464181..043b99a0dc87 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -100,6 +100,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @NixOS/nix-team @raitobeza
 /nixos/lib/eval-config.nix                            @infinisil
 /nixos/modules/system/activation/bootspec.nix         @grahamc @cole-h @raitobezarius
 /nixos/modules/system/activation/bootspec.cue         @grahamc @cole-h @raitobezarius
+/nixos/modules/misc/nixpkgs.nix                       @roberth
 /nixos/modules/misc/nixpkgs/read-only.nix             @roberth
 
 # NixOS integration test driver
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 4048fd685737..92ff00654d69 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -397,4 +397,7 @@ in
 
   # needs a full nixpkgs path to import nixpkgs
   meta.buildDocsInSandbox = false;
+  meta.maintainers = [
+    lib.maintainers.roberth
+  ];
 }
