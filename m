From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] influxdb2-cli: remove unused buildGoPackage
Date: Tue, 26 Dec 2023 09:02:31 +0000
Message-ID: <276877.patch.7ebd5b81b74e@nixpkgs.nixlore.dev>
In-Reply-To: <276877@nixpkgs.nixlore.dev>
References: <276877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276877/commits/7ebd5b81b74e9f9ddb341473bb50059b4123f565
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/influxdb2/cli.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
index dc7395a7eb7f..10a3278c101b 100644
--- a/pkgs/servers/nosql/influxdb2/cli.nix
+++ b/pkgs/servers/nosql/influxdb2/cli.nix
@@ -1,5 +1,4 @@
 { buildGoModule
-, buildGoPackage
 , fetchFromGitHub
 , lib
 }:
