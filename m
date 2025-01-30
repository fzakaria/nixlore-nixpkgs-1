From: "tarneo" <tarneo@tarneo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add tarneo
Date: Thu, 30 Jan 2025 14:27:33 +0000
Message-ID: <377989.patch.2625a84633dd@nixpkgs.nixlore.dev>
In-Reply-To: <377989@nixpkgs.nixlore.dev>
References: <377989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377989/commits/2625a84633dd05205bb7c573b7790c204ac73d2c
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58cf591b197f..ad8fd2a24f54 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24312,6 +24312,16 @@
     githubId = 186027;
     name = "Tarinaky";
   };
+  tarneo = {
+    email = "tarneo@tarneo.fr";
+    github = "tarneaux";
+    githubId = 62650051;
+    name = "Tarneo";
+    keys = [
+      { fingerprint = "74E9 F0A2 0B52 F743 674B  04A5 4E70 72A7 8326 617F"; }
+      { fingerprint = "BB7E 3E76 C8DB 37AF 94F3  22DF A106 AD72 EA62 ADDF"; }
+    ];
+  };
   tasmo = {
     email = "tasmo@tasmo.de";
     github = "tasmo";
