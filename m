From: "Anton-4" <17049058+Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add bhansconnect
Date: Wed, 05 Mar 2025 14:24:13 +0000
Message-ID: <387308.patch.265fde48bfa1@nixpkgs.nixlore.dev>
In-Reply-To: <387308@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308/commits/265fde48bfa13ba43de59fac3a3db965553953f5
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26184279eb81..4cb12e164348 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3231,6 +3231,11 @@
     githubId = 24254289;
     name = "Payas Relekar";
   };
+  bhansconnect = {
+    github = "bhansconnect";
+    githubId = 8334696;
+    name = "Brendan Hansknecht";
+  };
   bhasherbel = {
     email = "nixos.maintainer@bhasher.com";
     github = "BhasherBEL";
