From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: Add epireyn
Date: Fri, 23 May 2025 10:17:50 +0000
Message-ID: <410104.patch.a8bf682bdcc4@nixpkgs.nixlore.dev>
In-Reply-To: <410104@nixpkgs.nixlore.dev>
References: <410104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410104/commits/a8bf682bdcc4ee3b07ce02bb6674bf8f1e8a8eb1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I plan on maintaining `plant-it` and probably other self-hosted services.

(cherry picked from commit 838e42eb516e54be02bfe27161145a585a5eab32)
---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6763c52acb44..5f4dd5a246ca 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7423,6 +7423,11 @@
     githubId = 5085029;
     name = "Emanuele Peruffo";
   };
+  epireyn = {
+    github = "epireyn";
+    githubId = 48213068;
+    name = "Edgar Pireyn";
+  };
   equirosa = {
     email = "eduardo@eduardoquiros.com";
     github = "equirosa";
