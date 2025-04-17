From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang_27: 27.3.2 -> 27.3.3
Date: Thu, 17 Apr 2025 03:08:36 +0000
Message-ID: <399368.patch.cf45a63ff1c2@nixpkgs.nixlore.dev>
In-Reply-To: <399368@nixpkgs.nixlore.dev>
References: <399368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399368/commits/cf45a63ff1c29cc759213c5dbe9ced255a6e39d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/erlang/otp/releases/tag/OTP-27.3.3
https://github.com/erlang/otp/security/advisories/GHSA-37cp-fgq5-7wc2
(cherry picked from commit 2375935efe2a50717ee01c9dd758b72a391ff9a5)
---
 pkgs/development/interpreters/erlang/27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/27.nix b/pkgs/development/interpreters/erlang/27.nix
index 8acd7815772c..975cd1d45485 100644
--- a/pkgs/development/interpreters/erlang/27.nix
+++ b/pkgs/development/interpreters/erlang/27.nix
@@ -1,6 +1,6 @@
 { mkDerivation }:
 
 mkDerivation {
-  version = "27.3.2";
-  sha256 = "sha256-Pybkcm3pLt0wV+S9ia/BAmM1AKp/nVSAckEzNn4KjSg=";
+  version = "27.3.3";
+  sha256 = "sha256-OTCCfVeJADxKlmgk8rRE3uzY8Y9qYwY/ubiopWG/0ao=";
 }
