From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace-secret: add mainProgram
Date: Thu, 28 Dec 2023 12:52:23 +0000
Message-ID: <277323.patch.e8b78f9f2177@nixpkgs.nixlore.dev>
In-Reply-To: <277323@nixpkgs.nixlore.dev>
References: <277323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277323/commits/e8b78f9f21778c3da2e5b1c41e9284b79254f5b8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01cb168bb4eafad4730192a043b10eadaa79f7aa)
---
 pkgs/build-support/replace-secret/replace-secret.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/replace-secret/replace-secret.nix b/pkgs/build-support/replace-secret/replace-secret.nix
index 4881ba25f5d2..41f5cb042558 100644
--- a/pkgs/build-support/replace-secret/replace-secret.nix
+++ b/pkgs/build-support/replace-secret/replace-secret.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation {
       Since the secret is read from a file, it won't be leaked through
       '/proc/<pid>/cmdline', unlike when 'sed' or 'replace' is used.
     '';
+    mainProgram = "replace-secret";
   };
 }
