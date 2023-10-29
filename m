From: "Glenn Pratt" <gpratt@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] missed dep
Date: Sun, 29 Oct 2023 22:26:38 +0000
Message-ID: <264248.patch.96ef1f7b6cb7@nixpkgs.nixlore.dev>
In-Reply-To: <264248@nixpkgs.nixlore.dev>
References: <264248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264248/commits/96ef1f7b6cb77be2c2e7ce125b5e3870abbbb9d3
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
index 83720e2fa82b..7114383f002f 100644
--- a/pkgs/tools/admin/pulumi/default.nix
+++ b/pkgs/tools/admin/pulumi/default.nix
@@ -5,6 +5,7 @@
 , fetchFromGitHub
 , installShellFiles
 , git
+, autoPatchelfHook
   # passthru
 , runCommand
 , makeWrapper
