From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] erlang_24: mark end of life
Date: Thu, 17 Apr 2025 00:42:15 +0000
Message-ID: <399349.patch.84c1ad19431a@nixpkgs.nixlore.dev>
In-Reply-To: <399349@nixpkgs.nixlore.dev>
References: <399349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399349/commits/84c1ad19431ad55fbfb5383e344a7ff142661599
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/24.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/erlang/24.nix b/pkgs/development/interpreters/erlang/24.nix
index d2a841900802..f2268d0503ab 100644
--- a/pkgs/development/interpreters/erlang/24.nix
+++ b/pkgs/development/interpreters/erlang/24.nix
@@ -3,4 +3,9 @@
 mkDerivation {
   version = "24.3.4.17";
   sha256 = "sha256-V26pZEyFo+c+ztDDkjDNFK6LTw5xzF8gQYepWGNlGKg=";
+  meta.knownVulnerabilities = [
+    ''
+      Erlang OTP 24 is end of life and no longer maintained.
+    ''
+  ];
 }
