From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] fixup nixos/doc/manual/development/freeform-modules.section.md
Date: Wed, 14 Aug 2024 17:55:32 +0000
Message-ID: <334680.patch.5af8e09581f0@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/5af8e09581f0ead0da0807613af9c865be1192ec
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/doc/manual/development/freeform-modules.section.md | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index f0c7d9a0b655..12c2b393a40f 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -16,9 +16,7 @@ submodules.
 
 <!-- TODO: Link to more details on the record and submodule types -->
 
-Freeform records can also be used to achieve the same thing, and may be
-preferred in many scenarios due to their improved performance when
-compared to submodules and also the ability to declare "optional" fields.
+A similar result can be achieved with `types.record` with a `wildcardType`. Whereas `submodule` is designed to host logic inside of it, `record` is just a data container, and that lets it implement optional fields.
 
 Freeform records are used by simply passing `freeformType = types.anything`
 to a record type definition.
