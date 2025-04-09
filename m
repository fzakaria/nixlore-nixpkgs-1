From: "Brian McGee" <brian@bmcgee.ie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age: add age-plugin-sss to `passthru.plugins`
Date: Wed, 09 Apr 2025 14:31:02 +0000
Message-ID: <397392.patch.310aa17516f0@nixpkgs.nixlore.dev>
In-Reply-To: <397392@nixpkgs.nixlore.dev>
References: <397392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397392/commits/310aa17516f0ad5596ce32a02eface2a1585c415
X-GitHub-Login: brianmcgee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/age/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ag/age/package.nix b/pkgs/by-name/ag/age/package.nix
index 91c368133fc2..5041f3ba66b5 100644
--- a/pkgs/by-name/ag/age/package.nix
+++ b/pkgs/by-name/ag/age/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   age-plugin-tpm,
+  age-plugin-sss,
   age-plugin-ledger,
   age-plugin-yubikey,
   age-plugin-fido2-hmac,
@@ -58,6 +59,7 @@ buildGoModule (final: {
   passthru.plugins = {
     inherit
       age-plugin-tpm
+      age-plugin-sss
       age-plugin-ledger
       age-plugin-yubikey
       age-plugin-fido2-hmac
