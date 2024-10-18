From: "chiroptical" <chiroptical@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] erlang: 25.3.2.13 -> 25.3.2.15
Date: Fri, 18 Oct 2024 00:01:19 +0000
Message-ID: <349428.patch.8b2c339cbceb@nixpkgs.nixlore.dev>
In-Reply-To: <349428@nixpkgs.nixlore.dev>
References: <349428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349428/commits/8b2c339cbceb2375abc8dbdbad4fe8e0f2110794
X-GitHub-Login: chiroptical
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/25.nix b/pkgs/development/interpreters/erlang/25.nix
index 2a5f82d6b8f3..d1c6e0aff3c9 100644
--- a/pkgs/development/interpreters/erlang/25.nix
+++ b/pkgs/development/interpreters/erlang/25.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "25.3.2.13";
-  sha256 = "sha256-ZBk6oOT0vFY66ttyn4G2zy7Ur5bDKkxPzlTsZPaiosc=";
+  version = "25.3.2.15";
+  sha256 = "sha256-y1QZZ+W5jkAygTRtXVu6FyG4I98SGXXourDfPPlEfg8=";
 }
