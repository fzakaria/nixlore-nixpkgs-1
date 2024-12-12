From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchFromGitHub: expose tag argument
Date: Thu, 12 Dec 2024 03:11:13 +0000
Message-ID: <364439.patch.6e8874307f91@nixpkgs.nixlore.dev>
In-Reply-To: <364439@nixpkgs.nixlore.dev>
References: <364439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364439/commits/6e8874307f919d2a0f80e4227bb6f69e60bd9b4f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ce33e20a03de383dea7d04ec5680d342a8345493)
---
 pkgs/build-support/fetchgithub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index f80e01295533..ed24a6239449 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -73,5 +73,5 @@ let
   ) // privateAttrs // passthruAttrs // { inherit name; };
 in
 
-fetcher fetcherArgs // { meta = newMeta; inherit rev owner repo; }
+fetcher fetcherArgs // { meta = newMeta; inherit rev owner repo tag; }
 )
