From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] vscode-extensions.redhat.java: 1.30.2024041908 -> 1.41.2025031108
Date: Tue, 11 Mar 2025 13:11:25 +0000
Message-ID: <388972.patch.ce9bb4adafd5@nixpkgs.nixlore.dev>
In-Reply-To: <388972@nixpkgs.nixlore.dev>
References: <388972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388972/commits/ce9bb4adafd5d68b5fea9d4f1753e8ac8b1ea403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 7cf585f71f63..fc0d9fc44d98 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4074,8 +4074,8 @@ let
         mktplcRef = {
           name = "java";
           publisher = "redhat";
-          version = "1.30.2024041908";
-          hash = "sha256-2VaB7duzDmoQYxLHIuC9yghJvmVnWJIBfH75xq5ljPg=";
+          version = "1.41.2025031108";
+          hash = "sha256-wUkZV2ox8zwU+mgagKQPDq/ZZfmlO4RtcWducNaS8+4=";
         };
         buildInputs = [ jdk ];
         meta = {
