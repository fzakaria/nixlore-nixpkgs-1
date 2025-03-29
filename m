From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teleport_17: 17.4.0 -> 17.4.1
Date: Sat, 29 Mar 2025 17:45:35 +0000
Message-ID: <394386.patch.a3913326f1a3@nixpkgs.nixlore.dev>
In-Reply-To: <394386@nixpkgs.nixlore.dev>
References: <394386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394386/commits/a3913326f1a3ea21e789789a8d37a7fbcabc51d6
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/gravitational/teleport/releases/tag/v17.4.1
Diff: https://github.com/gravitational/teleport/compare/v17.4.0...v17.4.1
---
 pkgs/servers/teleport/17/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/17/default.nix b/pkgs/servers/teleport/17/default.nix
index b9ddbff587bd..99571476bd3c 100644
--- a/pkgs/servers/teleport/17/default.nix
+++ b/pkgs/servers/teleport/17/default.nix
@@ -2,8 +2,8 @@
 import ../generic.nix (
   args
   // {
-    version = "17.4.0";
-    hash = "sha256-O/JMv757DcO7x8Lh5cMeoa1GPvtQETxUlW2meMSSoM0=";
+    version = "17.4.1";
+    hash = "sha256-wXQ2ZFbx/Nx8BzJK/yOGrtGs9ELhRRYlPQIbgBegOHQ=";
     vendorHash = "sha256-C2YpZr9baUUE3pPHXNCIppujYQkioC9DWzSqeigmzmE=";
     pnpmHash = "sha256-Hh4R+mkJJp9CR4NHw+VFzLPxb7e9T1BQkey0in2t934=";
     cargoHash = "sha256-0PT9y56V/WHo3M5TcpVWBuHcQMZ0w2L4rEuXuTvVNFU=";
