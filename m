From: =?utf-8?q?Attila_Ol=C3=A1h?= <attila.olah@netstal.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add attila
Date: Fri, 20 Sep 2024 15:26:36 +0000
Message-ID: <343292.patch.2e229394f61b@nixpkgs.nixlore.dev>
In-Reply-To: <343292@nixpkgs.nixlore.dev>
References: <343292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343292/commits/2e229394f61b1da67522cc56692cb4ef78775b5a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 67481034a7ee..41dfcb18fc7e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2028,6 +2028,13 @@
     github = "Atry";
     githubId = 601530;
   };
+  attila = {
+    name = "Attila Oláh";
+    email = "attila@dorn.haus";
+    github = "attilaolah";
+    githubId = 196617;
+    keys = [ { fingerprint = "BF2E 4759 74D3 88E0 E30C  9604 07E6 C064 3FD1 42C3"; } ];
+  };
   auchter = {
     name = "Michael Auchter";
     email = "a@phire.org";
