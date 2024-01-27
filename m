From: "Andrei Volt" <andrei@avolt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] maintainers: add andreivolt
Date: Sat, 27 Jan 2024 20:22:40 +0000
Message-ID: <284327.patch.c64ea6aa0087@nixpkgs.nixlore.dev>
In-Reply-To: <284327@nixpkgs.nixlore.dev>
References: <284327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284327/commits/c64ea6aa008726290acd8c004b01399318ad5e16
X-GitHub-Login: andreivolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                 | 7 +++++++
 pkgs/applications/audio/spotify-cli/default.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97c1c4d50ae5..b368ea756eb7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1132,6 +1132,13 @@
     githubId = 24651767;
     name = "Felix Andreas";
   };
+  andreivolt = {
+    email = "andrei@avolt.net";
+    github = "andreivolt";
+    githubId = 65222;
+    name = "Andrei Volt";
+    keys = [{ fingerprint = "FD5C 5856 405F 4AF1 F2C1  CA3C 36D6 CB53 36F6 8AC5"; }];
+  };
   andres = {
     email = "ksnixos@andres-loeh.de";
     github = "kosmikus";
diff --git a/pkgs/applications/audio/spotify-cli/default.nix b/pkgs/applications/audio/spotify-cli/default.nix
index 81678734e22c..28ee092c8d98 100644
--- a/pkgs/applications/audio/spotify-cli/default.nix
+++ b/pkgs/applications/audio/spotify-cli/default.nix
@@ -27,5 +27,6 @@ buildPythonPackage rec {
     description = "Control Spotify playback on any device through the command line.";
     homepage = "https://github.com/ledesmablt/spotify-cli";
     license = licenses.mit;
+    maintainers = with maintainers; [ andreivolt ];
   };
 }
