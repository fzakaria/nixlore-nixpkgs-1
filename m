From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add purefns
Date: Sat, 09 Mar 2024 22:09:32 +0000
Message-ID: <294582.patch.ee76baf01c34@nixpkgs.nixlore.dev>
In-Reply-To: <294582@nixpkgs.nixlore.dev>
References: <294582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294582/commits/ee76baf01c34ce2f112b9b18a3910d428f26f43c
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 5 +++++
 pkgs/development/python-modules/ntlmlib/default.nix | 1 +
 2 files changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cba31c18d0b..bd3de55ded45 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15784,6 +15784,11 @@
     githubId = 5636;
     name = "Steve Purcell";
   };
+  purefns = {
+    name = "James Adam";
+    github = "purefns";
+    githubId = 44219367;
+  };
   putchar = {
     email = "slim.cadoux@gmail.com";
     matrix = "@putch4r:matrix.org";
diff --git a/pkgs/development/python-modules/ntlmlib/default.nix b/pkgs/development/python-modules/ntlmlib/default.nix
index 4edf294cbebe..7015816336ff 100644
--- a/pkgs/development/python-modules/ntlmlib/default.nix
+++ b/pkgs/development/python-modules/ntlmlib/default.nix
@@ -28,5 +28,6 @@ buildPythonPackage rec {
     description = "A robust, fast and efficient ‘first-class’ Python Library for NTLM authentication, signing and encryption";
     license = lib.licenses.asl20;
     homepage = "https://github.com/ianclegg/ntlmlib/";
+    maintainers = with lib.maintainers; [ purefns ];
   };
 }
