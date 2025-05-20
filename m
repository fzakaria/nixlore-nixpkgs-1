From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/32] formatting
Date: Tue, 20 May 2025 14:26:23 +0000
Message-ID: <409083.patch.f90f6f90ced4@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/f90f6f90ced4c3f11da93c4dac7b0f34f3aa3da0
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 410aa1eac13b..7a2128918d81 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -115,7 +115,9 @@ let
     substituteInPlace ./configuration/configuration.md \
       --replace-fail \
           '@MODULE_CHAPTERS@' \
-          ${escapeShellArg (concatMapStringsSep "\n" (p: builtins.baseNameOf "${p.value}") config.meta.doc)}
+          ${escapeShellArg (
+            concatMapStringsSep "\n" (p: builtins.baseNameOf "${p.value}") config.meta.doc
+          )}
 
     substituteInPlace ./nixos-options.md \
       --replace-fail \
