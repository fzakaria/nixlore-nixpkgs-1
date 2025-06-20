From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/profiles/minimal: don't generate fish completions
Date: Fri, 20 Jun 2025 05:22:06 +0000
Message-ID: <418328.patch.dbf39b7ddb14@nixpkgs.nixlore.dev>
In-Reply-To: <418328@nixpkgs.nixlore.dev>
References: <418328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418328/commits/dbf39b7ddb142eed801ec0aabcd155d28a3fd458
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index f4b0ea0668a6..ddeca9601e66 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -27,6 +27,7 @@ in
     # The lessopen package pulls in Perl.
     less.lessopen = mkDefault null;
     command-not-found.enable = mkDefault false;
+    fish.generateCompletions = mkDefault false;
   };
 
   # This pulls in nixos-containers which depends on Perl.
