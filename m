From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] teleport_15: 15.4.31 -> 15.4.33
Date: Thu, 24 Apr 2025 07:57:03 +0000
Message-ID: <401346.patch.ff5bf1bb9b40@nixpkgs.nixlore.dev>
In-Reply-To: <401346@nixpkgs.nixlore.dev>
References: <401346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401346/commits/ff5bf1bb9b4048209e6a87b9e6c0993a5b771942
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs: https://github.com/gravitational/teleport/releases/tag/v15.4.32 https://github.com/gravitational/teleport/releases/tag/v15.4.33
Diff: https://github.com/gravitational/teleport/compare/v15.4.31...v15.4.33
---
 pkgs/servers/teleport/15/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/teleport/15/default.nix b/pkgs/servers/teleport/15/default.nix
index d20280cebef5..9c88e4c51f69 100644
--- a/pkgs/servers/teleport/15/default.nix
+++ b/pkgs/servers/teleport/15/default.nix
@@ -2,8 +2,8 @@
 import ../generic.nix (
   args
   // {
-    version = "15.4.31";
-    hash = "sha256-3jbz10ru5SqSGLH9m5rTmPfN9fxSmYJXrbV7B2Bh2Mo=";
+    version = "15.4.33";
+    hash = "sha256-glf0JCsUZD0o3C+3lJ9V2wvamZa8bKySVi/sLo11Mvk=";
     vendorHash = "sha256-J4N2VbiIzfyZJtFvmwW6xZLxB2F9bDRRDfOaWLoHT/4=";
     yarnHash = "sha256-3Ady46LXa3TSSwmWY+GDiS1j5qR5VIuJ5Z+iW5g0SAA=";
     cargoHash = "sha256-aXKrUo+Q9gK09TP9W2PQ3TjDwBtIlUopZL6AJVAiszE=";
