From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python311Packages.construct: remove unused input
Date: Thu, 16 Nov 2023 08:24:12 +0000
Message-ID: <267848.patch.64a834ae94a9@nixpkgs.nixlore.dev>
In-Reply-To: <267848@nixpkgs.nixlore.dev>
References: <267848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267848/commits/64a834ae94a99a1bd0d25b3dc9046ccdfe8364fe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/construct/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/construct/default.nix b/pkgs/development/python-modules/construct/default.nix
index d09ba5ffb8c4..2b7a690ee83c 100644
--- a/pkgs/development/python-modules/construct/default.nix
+++ b/pkgs/development/python-modules/construct/default.nix
@@ -7,7 +7,6 @@
 , fetchFromGitHub
 , lz4
 , numpy
-, pytest-benchmark
 , pytestCheckHook
 , pythonOlder
 , ruamel-yaml
