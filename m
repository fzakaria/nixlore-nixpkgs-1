From: "hbere" <git@berezowski.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add berezowski
Date: Sun, 11 May 2025 16:12:27 +0000
Message-ID: <406209.patch.699f0ac2110a@nixpkgs.nixlore.dev>
In-Reply-To: <406209@nixpkgs.nixlore.dev>
References: <406209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406209/commits/699f0ac2110ae235c1d7785496d8bb80d37a3e41
X-GitHub-Login: berezowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 825d85f95ef1..b7f49ff43f96 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3466,6 +3466,12 @@
     githubId = 20448408;
     keys = [ { fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696"; } ];
   };
+  berezowski = {
+    email = "nix@berezowski.de";
+    github = "berezowski";
+    githubId = 2563136;
+    name = "Hubert Berezowski";
+  };
   bergey = {
     email = "bergey@teallabs.org";
     github = "bergey";
