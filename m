From: "Nicholas Hassan" <nick@hassan.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] duti: add maintainer n-hass
Date: Sat, 23 Nov 2024 05:16:34 +0000
Message-ID: <358321.patch.a16362fe1d44@nixpkgs.nixlore.dev>
In-Reply-To: <358321@nixpkgs.nixlore.dev>
References: <358321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358321/commits/a16362fe1d441c5e773ff7a17ec8c518c404649e
X-GitHub-Login: n-hass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2264471522f5ab2ca2942e8b4410e2ce0b749fd)
---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6f150c43eab4..fcbe07ec7194 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15560,6 +15560,13 @@
     githubId = 399535;
     name = "Niklas Hambüchen";
   };
+  n-hass = {
+    email = "nick@hassan.host";
+    github = "n-hass";
+    githubId = 72363381;
+    name = "n-hass";
+    keys = [ { fingerprint = "FDEE 6116 DBA7 8840 7323  4466 A371 5973 2728 A6A6"; } ];
+  };
   nhnn = {
     matrix = "@nhnn:nhnn.dev";
     github = "thenhnn";
