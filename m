From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add lenny
Date: Sun, 06 Oct 2024 18:41:43 +0000
Message-ID: <346918.patch.f3c7acc49f9e@nixpkgs.nixlore.dev>
In-Reply-To: <346918@nixpkgs.nixlore.dev>
References: <346918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346918/commits/f3c7acc49f9e8d8a3cf3aa9be92b2ef47a5b9830
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 638ef6ea7125..8c1b474b231b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12193,6 +12193,11 @@
     github = "lenivaya";
     githubId = 49302467;
   };
+  lenny = {
+    name = "Lenny.";
+    matrix = "lenny@flipdot.org";
+    keys = [ { fingerprint = "6D63 2D4D 0CFE 8D53 F5FD  C7ED 738F C800 6E9E A634"; } ];
+  };
   leo248 = {
     github = "leo248";
     githubId = 95365184;
