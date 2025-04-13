From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/minver: bump to nix 2.18.0
Date: Sun, 13 Apr 2025 20:42:45 +0000
Message-ID: <398444.patch.40cc908fabc2@nixpkgs.nixlore.dev>
In-Reply-To: <398444@nixpkgs.nixlore.dev>
References: <398444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398444/commits/40cc908fabc2e23730f0572b411471a16bd75f1a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improved sentence:

**This version was released in September 2023**, which should provide **users with sufficient time to upgrade**.

Bumping to this version allows us to use unsafeDiscardReferences for NixOS images.
Additionally, the current minimum version (2.3.17) contains **several unpatched security vulnerabilities** as documented in the Nix security advisories.
While not all vulnerabilities apply to version 2.3, maintaining an older version requirement would force us to run that same version for regression testing,
which is problematic from a security perspective.
---
 lib/minver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/minver.nix b/lib/minver.nix
index cb9c6ee3156f..6d45ed5c6f0f 100644
--- a/lib/minver.nix
+++ b/lib/minver.nix
@@ -1,2 +1,2 @@
 # Expose the minimum required version for evaluating Nixpkgs
-"2.3.17"
+"2.18.0"
