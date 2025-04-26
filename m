From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add ninelore
Date: Sat, 26 Apr 2025 10:52:02 +0000
Message-ID: <401998.patch.a2062932a11d@nixpkgs.nixlore.dev>
In-Reply-To: <401998@nixpkgs.nixlore.dev>
References: <401998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401998/commits/a2062932a11de45970c14fb1d0b24353a4132221
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fa92966782fd..a9f65180ba73 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17356,6 +17356,13 @@
     name = "Guilhem Saurel";
     keys = [ { fingerprint = "9B1A 7906 5D2F 2B80 6C8A  5A1C 7D2A CDAF 4653 CF28"; } ];
   };
+  ninelore = {
+    name = "Ingo Reitz";
+    email = "9l@9lo.re";
+    matrix = "@9lore:tchncs.de";
+    github = "ninelore";
+    githubId = 21343557;
+  };
   ninjafb = {
     email = "oscar@oronberg.com";
     github = "NinjaFB";
