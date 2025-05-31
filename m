From: "Mohammad Rafiq" <rafiq@rrv.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rrvsh
Date: Sat, 31 May 2025 13:35:44 +0000
Message-ID: <412668.patch.67c058d737df@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668/commits/67c058d737df067009ff7e4d8dce79a5123debec
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8f80c54e9f0e..284f71476630 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -21717,6 +21717,12 @@
     keys = [ { fingerprint = "7DCA 5615 8AB2 621F 2F32  9FF4 1C7C E491 479F A273"; } ];
     name = "Rahul Butani";
   };
+  rrvsh = {
+    email = "rafiq@rrv.sh";
+    github = "rrvsh";
+    githubId = 20300874;
+    name = "Mohammad Rafiq";
+  };
   rseichter = {
     email = "nixos.org@seichter.de";
     github = "rseichter";
