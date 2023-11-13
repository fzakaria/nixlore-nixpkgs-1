From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/forgejo/docs: clarify sentence
Date: Mon, 13 Nov 2023 17:07:31 +0000
Message-ID: <267248.patch.268575a42a29@nixpkgs.nixlore.dev>
In-Reply-To: <267248@nixpkgs.nixlore.dev>
References: <267248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267248/commits/268575a42a29753346c5b359380355e4e7dad10d
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Trolli Schmittlauch <schmittlauch@users.noreply.github.com>
---
 nixos/doc/manual/release-notes/rl-2311.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index f6512d07097f..2fd64a39fc68 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -139,7 +139,7 @@
 
 - [c2FmZQ](https://github.com/c2FmZQ/c2FmZQ/), an application that can securely encrypt, store, and share files, including but not limited to pictures and videos. Available as [services.c2fmzq-server](#opt-services.c2fmzq-server.enable).
 
-- [forgejo](https://forgejo.org/), a git forge. Previously deployed as a drop-in to gitea. Available as [services.forgejo](#opt-services.forgejo.enable). See migration instructions in [manual](https://nixos.org/manual/nixos/stable#module-forgejo)
+- [forgejo](https://forgejo.org/), a git forge. Previously deployed as a drop-in replacement package in the gitea module. Available as [services.forgejo](#opt-services.forgejo.enable). See migration instructions in [manual](https://nixos.org/manual/nixos/stable#module-forgejo)
 
 ## Backward Incompatibilities {#sec-release-23.11-incompatibilities}
 
