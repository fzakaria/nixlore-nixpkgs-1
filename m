From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace-secret: add mainProgram
Date: Wed, 22 Nov 2023 13:26:29 +0000
Message-ID: <269183.patch.01cb168bb4ea@nixpkgs.nixlore.dev>
In-Reply-To: <269183@nixpkgs.nixlore.dev>
References: <269183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269183/commits/01cb168bb4eafad4730192a043b10eadaa79f7aa
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
