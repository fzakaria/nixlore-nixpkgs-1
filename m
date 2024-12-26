From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coreutils: 1.2.3 -> 4.5.6
Date: Thu, 26 Dec 2024 11:31:52 +0000
Message-ID: <368305.patch.79c89f2aa524@nixpkgs.nixlore.dev>
In-Reply-To: <368305@nixpkgs.nixlore.dev>
References: <368305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368305/commits/79c89f2aa5245bbb0acfef57f9c0281e01d37c1c
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/default.nix b/default.nix
index bdab048245e2..3b54621f528f 100644
--- a/default.nix
+++ b/default.nix
@@ -28,3 +28,4 @@ if !builtins ? nixVersion || builtins.compareVersions requiredVersion builtins.n
 else
 
   import ./pkgs/top-level/impure.nix
+  # test
