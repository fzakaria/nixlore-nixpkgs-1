From: "Brendan Early" <mymindstorm@evermiss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mymindstorm
Date: Wed, 26 Mar 2025 01:36:23 +0000
Message-ID: <393262.patch.f0b96e89b106@nixpkgs.nixlore.dev>
In-Reply-To: <393262@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262/commits/f0b96e89b10691d38a9e98dcce9ba31bc09c68f9
X-GitHub-Login: mymindstorm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ded32a943da7..95b9b6d29eb4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16452,6 +16452,13 @@
     githubId = 6295090;
     name = "Mats";
   };
+  mymindstorm = {
+    name = "Brendan Early";
+    email = "mymindstorm@evermiss.net";
+    github = "mymindstorm";
+    githubId = 27789806;
+    keys = [ { fingerprint = "52B9 A09F 788F 4D1F 0C94  9EBE EE39 A9F3 0C9D 72B5"; } ];
+  };
   mynacol = {
     github = "Mynacol";
     githubId = 26695166;
