From: "David E. C. Kopczynski" <david.kop.dk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add Jojo4GH
Date: Fri, 15 Nov 2024 04:34:13 +0000
Message-ID: <356071.patch.f640d0570df9@nixpkgs.nixlore.dev>
In-Reply-To: <356071@nixpkgs.nixlore.dev>
References: <356071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356071/commits/f640d0570df9caca074823baef64f5be8fa6a62c
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b42fb30589cc..421784775bc1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10708,6 +10708,11 @@
     name = "Joonas Rautiola";
     keys = [ { fingerprint = "87EC DD30 6614 E510 5299  F0D4 090E B48A 4669 AA54"; } ];
   };
+  Jojo4GH = {
+    name = "Jonas Broeckmann";
+    github = "Jojo4GH";
+    githubId = 36777568;
+  };
   jojosch = {
     name = "Johannes Schleifenbaum";
     email = "johannes@js-webcoding.de";
