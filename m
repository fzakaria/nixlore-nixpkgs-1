From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastapi-cli: add mainProgram and changelog
Date: Sun, 07 Jul 2024 17:09:51 +0000
Message-ID: <325314.patch.ae5109cf597d@nixpkgs.nixlore.dev>
In-Reply-To: <325314@nixpkgs.nixlore.dev>
References: <325314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325314/commits/ae5109cf597d3b724ddac4e8976ef95b522f0a98
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastapi-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/fastapi-cli/default.nix b/pkgs/development/python-modules/fastapi-cli/default.nix
index f717ccee0428..66aefe6671ef 100644
--- a/pkgs/development/python-modules/fastapi-cli/default.nix
+++ b/pkgs/development/python-modules/fastapi-cli/default.nix
@@ -51,6 +51,8 @@ let self = buildPythonPackage rec {
   meta = with lib; {
     description = "Run and manage FastAPI apps from the command line with FastAPI CLI";
     homepage = "https://github.com/tiangolo/fastapi-cli";
+    changelog = "https://github.com/tiangolo/fastapi-cli/releases/tag/${version}";
+    mainProgram = "fastapi";
     license = licenses.mit;
     maintainers = with maintainers; [ ];
   };
