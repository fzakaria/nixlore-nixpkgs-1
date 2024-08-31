From: "Sav Tripodi" <42227195+savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: 1.16 -> 1.17 update default
Date: Sat, 31 Aug 2024 07:47:24 +0000
Message-ID: <338569.patch.407c48557100@nixpkgs.nixlore.dev>
In-Reply-To: <338569@nixpkgs.nixlore.dev>
References: <338569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338569/commits/407c48557100f1b8a685605d805f8f5fdc7ea8cb
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 8b93f09dd92d..23649ca76f26 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -43,7 +43,7 @@ let
       elvis-erlang = callPackage ./elvis-erlang { };
 
       # BEAM-based languages.
-      elixir = elixir_1_16;
+      elixir = elixir_1_17;
 
       elixir_1_17 = lib'.callElixir ../interpreters/elixir/1.17.nix {
         inherit erlang;
