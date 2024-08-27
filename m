From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_27: 27.3 -> 27.4
Date: Tue, 27 Aug 2024 21:28:33 +0000
Message-ID: <337804.patch.8c45ce78166c@nixpkgs.nixlore.dev>
In-Reply-To: <337804@nixpkgs.nixlore.dev>
References: <337804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337804/commits/8c45ce78166ccb9bc08eb9eb9eca67103b443dc1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/protocolbuffers/protobuf/compare/v27.3...v27.4

Changelog:
https://github.com/protocolbuffers/protobuf/releases/tag/v27.4
---
 pkgs/development/libraries/protobuf/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/27.nix b/pkgs/development/libraries/protobuf/27.nix
index 258ae10bd83d..9945587daecc 100644
--- a/pkgs/development/libraries/protobuf/27.nix
+++ b/pkgs/development/libraries/protobuf/27.nix
@@ -1,6 +1,6 @@
 { callPackage, ... } @ args:
 
 callPackage ./generic.nix ({
-  version = "27.3";
-  hash = "sha256-JZtRNGjAns1VJ+0831AzgOaBQkHAnnLxeXs4SoXlXpE=";
+  version = "27.4";
+  hash = "sha256-PejX1RlEw8ASU7vWMdpQ8WaPJrxURK01GXBx+pvwV4I=";
 } // args)
