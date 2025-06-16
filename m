From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang_27: 27.3.4 -> 27.3.4.1
Date: Mon, 16 Jun 2025 14:35:22 +0000
Message-ID: <417257.patch.bcb6aa566b1f@nixpkgs.nixlore.dev>
In-Reply-To: <417257@nixpkgs.nixlore.dev>
References: <417257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417257/commits/bcb6aa566b1fb60bed66881f6bcb5c8d363ec4e4
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-27.3.4.1
https://cna.erlef.org/cves/cve-2025-4748.html
(cherry picked from commit 818fb54d493983ac869f8eda3180158017f06b52)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index c2fe8772b4df..599cebd342bc 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.3.4";
-  sha256 = "sha256-RZiN17k5fSIQUYxOoAts5iy/obgoPM0RFB5YXAfkTSk=";
+  version = "27.3.4.1";
+  sha256 = "sha256-L9VgcdO1TyLNm+vke90w6Xuq/T3uKzmU4d0uYEfyQlc=";
 }
