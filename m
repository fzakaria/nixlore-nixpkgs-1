From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rl-2411: Match to master branch
Date: Thu, 28 Nov 2024 20:23:16 +0000
Message-ID: <359949.patch.f2a770702e4c@nixpkgs.nixlore.dev>
In-Reply-To: <359949@nixpkgs.nixlore.dev>
References: <359949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359949/commits/f2a770702e4c0ef7b8a0adcc8204329cddebef8f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than https://github.com/NixOS/nixpkgs/pull/359942 and
https://github.com/NixOS/nixpkgs/pull/359946, this is the only
difference between the file on master vs release-24.11

Doing this allows backporting restructuring of this document on master
without having to resolve merge conflicts
---
 nixos/doc/manual/release-notes/rl-2411.section.md | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 663b48653010..39d00f2e290c 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -749,12 +749,9 @@
   - The `atlassian-crowd` package and its `services.crowd` NixOS module
   - The `atlassian-jira` package and its `services.jira` NixOS module
 
-
 - `python3Packages.nose` has been removed, as it has been deprecated and unmaintained for almost a decade and does not work on Python 3.12.
   Please switch to `pytest` or another test runner/framework.
 
-- torq has been removed because upstreamed went closed source.
-
 - `dotnet-sdk`, `dotnet-runtime`, and all other dotnet packages now use a
   wrapper package containing `bin/dotnet`, build hooks, etc. If you need to
   reference the underlying dotnet distribution (DOTNET_ROOT) you should use e.g.
@@ -769,6 +766,8 @@
   rather than dotnet 6. For packages that still need dotnet 6, use
   `dotnet-sdk_6`, etc.
 
+- torq has been removed because upstreamed went closed source.
+
 ## Other Notable Changes {#sec-release-24.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
