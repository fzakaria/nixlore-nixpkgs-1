From: "Jessie Ross" <j@scjr.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] command-not-found: Improve documentation
Date: Fri, 13 Jun 2025 11:23:55 +0000
Message-ID: <416425.patch.0309303c7ee9@nixpkgs.nixlore.dev>
In-Reply-To: <416425@nixpkgs.nixlore.dev>
References: <416425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416425/commits/0309303c7ee90c076f7db18ad4fe63abf690de49
X-GitHub-Login: jessie-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/command-not-found/command-not-found.nix        | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index ec2927805d59..40ee958a0a49 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -37,6 +37,12 @@ in
       description = ''
         Whether interactive shells should show which Nix package (if
         any) provides a missing command.
+
+        Requires nix-channels to be set and downloaded (sudo nix-channels --update.)
+
+        See also nix-index and nix-index-database as an alternative for flakes-based systems.
+
+        Additionally, having the env var NIX_AUTO_RUN set will automatically run the matching package, and with NIX_AUTO_RUN_INTERACTIVE it will confirm the package before running.
       '';
     };
 
