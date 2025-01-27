From: "Preston Hager" <preston@hagerfamily.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] Added maintainer prestonhager
Date: Mon, 27 Jan 2025 20:52:17 +0000
Message-ID: <377405.patch.d1b7ec8f5f17@nixpkgs.nixlore.dev>
In-Reply-To: <377405@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405/commits/d1b7ec8f5f17a76ebd5e15138b9590b51503858b
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added myself as a maintainer for future packages.
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 760fbc264d22..8a47e65f0a73 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18467,6 +18467,13 @@
     githubId = 246631;
     keys = [ { fingerprint = "3E46 7EF1 54AA A1D0 C7DF  A694 E45C B17F 1940 CA52"; } ];
   };
+  prestonhager = {
+    name = "Preston Hager";
+    email = "preston@hagerfamily.com";
+    github = "PrestonHager";
+    githubId = 15862207;
+    keys = [ { fingerprint = "3C5C CAEA 1F71 F5A0 29C0  98F5 F2FF 516B 32A2 B82E"; } ];
+  };
   priegger = {
     email = "philipp@riegger.name";
     github = "priegger";
