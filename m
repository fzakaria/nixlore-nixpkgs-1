From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/ma27: drop pgp fp
Date: Tue, 26 Dec 2023 18:33:45 +0000
Message-ID: <276954.patch.9dbb6db78b53@nixpkgs.nixlore.dev>
In-Reply-To: <276954@nixpkgs.nixlore.dev>
References: <276954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276954/commits/9dbb6db78b5312a02b425385cf30699ccae2959b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long story short, I decided to ditch PGP for good. Soon I'll revoke the
key referenced in here, so there's no point in keeping it.
---
 maintainers/maintainer-list.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bb21521c1970..a6fcda5ce9ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11038,9 +11038,6 @@
     github = "Ma27";
     githubId = 6025220;
     name = "Maximilian Bosch";
-    keys = [{
-      fingerprint = "62B9 9C26 F046 721E 26B0  04F6 D006 A998 C6AB FDF1";
-    }];
   };
   ma9e = {
     email = "sean@lfo.team";
