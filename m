From: "Emre Cebi" <emre@cebi.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] maintainers: add samemrecebi
Date: Mon, 13 May 2024 17:05:23 +0000
Message-ID: <311416.patch.c9826b55f73d@nixpkgs.nixlore.dev>
In-Reply-To: <311416@nixpkgs.nixlore.dev>
References: <311416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311416/commits/c9826b55f73d4a065bd656d2bb073e9ba4b7c45b
X-GitHub-Login: samemrecebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 6 ++++++
 pkgs/development/libraries/hunspell/dictionaries.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 789da06a6adc..b458ee693094 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17886,6 +17886,12 @@
     githubId = 6022042;
     name = "Sam Parkinson";
   };
+  samemrecebi = {
+    name = "Emre Çebi";
+    email = "emre@cebi.io";
+    github = "samemrecebi";
+    githubId = 64419750;
+  };
   samhug = {
     email = "s@m-h.ug";
     github = "samhug";
diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 3608f805e942..33307fba81af 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -990,6 +990,7 @@ rec {
       description = "Hunspell dictionary for Turkish (Turkey) from tdd-ai";
       homepage = "https://github.com/tdd-ai/hunspell-tr/";
       license = with licenses; [mpl20];
+      maintainers = with maintainers; [ samemrecebi ];
       platforms = platforms.all;
     };
   };
