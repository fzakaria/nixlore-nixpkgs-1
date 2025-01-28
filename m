From: "Alexander Kjeldaas" <alexander.kjeldaas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aider-chat: 0.71.1 -> 0.73.0
Date: Tue, 28 Jan 2025 08:25:32 +0000
Message-ID: <377506.patch.6dfc593e9197@nixpkgs.nixlore.dev>
In-Reply-To: <377506@nixpkgs.nixlore.dev>
References: <377506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377506/commits/6dfc593e919774ede5c939bb545a61b547842925
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aider-chat/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
index 240db1406353..b5155b88ef29 100644
--- a/pkgs/development/python-modules/aider-chat/default.nix
+++ b/pkgs/development/python-modules/aider-chat/default.nix
@@ -12,7 +12,7 @@ let
     self = python3;
     packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
   };
-  version = "0.72.1";
+  version = "0.73.0";
   aider-chat = python3.pkgs.buildPythonPackage {
     pname = "aider-chat";
     inherit version;
@@ -22,7 +22,7 @@ let
       owner = "Aider-AI";
       repo = "aider";
       tag = "v${version}";
-      hash = "sha256-5dV1EW4qx2tXDlbzyS8CT3p0MXgdKVdIGVLDEQF/4Zc=";
+      hash = "sha256-wcrwm4mn4D6pYgoCa5iKcKmt4QmhOXOfObUl7Gevukg=";
     };
 
     pythonRelaxDeps = true;
