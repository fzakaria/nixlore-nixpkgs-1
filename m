From: "chiroptical" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] erlang_25: 25.3.2.16 -> 25.3.2.18
Date: Fri, 07 Mar 2025 03:36:18 +0000
Message-ID: <387790.patch.1dccb2260ffb@nixpkgs.nixlore.dev>
In-Reply-To: <387790@nixpkgs.nixlore.dev>
References: <387790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387790/commits/1dccb2260ffb29fb85505ce1dbe7d38391dc1c67
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3cdc753f4e53e0a8d5c65e483d56d0444b3484f8)
---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index dd2e5e945bb4..bd158cf04892 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.16";
-  sha256 = "sha256-fo2wRC+Yb5Tfw6dgDhHv77SFtFMYYKnAZqQSapkWkEw=";
+  version = "25.3.2.18";
+  sha256 = "sha256-PmDEJ0o6s27K0+g9zUXkmwbqibXNWQkF412DFYizrd8=";
 }
