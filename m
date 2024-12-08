From: "shobu" <shobu13@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add serhao
Date: Sun, 08 Dec 2024 22:05:25 +0000
Message-ID: <363386.patch.2d6c1ce583b3@nixpkgs.nixlore.dev>
In-Reply-To: <363386@nixpkgs.nixlore.dev>
References: <363386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363386/commits/2d6c1ce583b38a12beb70a3a82a47d1c139f786a
X-GitHub-Login: shobu13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 28 +++++++++++--------
 .../hy/hyprland-workspaces/package.nix        |  8 ++++--
 2 files changed, 23 insertions(+), 13 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 70b4b15b8710..5c976a2ed7c5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2,18 +2,18 @@
   List of NixOS maintainers.
    ```nix
    handle = {
-     # Required
-     name = "Your name";
+   # Required
+   name = "Your name";
 
-     # Optional, but at least one of email, matrix or githubId must be given
-     email = "address@example.org";
-     matrix = "@user:example.org";
-     github = "GithubUsername";
-     githubId = your-github-id;
+   # Optional, but at least one of email, matrix or githubId must be given
+   email = "address@example.org";
+   matrix = "@user:example.org";
+   github = "GithubUsername";
+   githubId = your-github-id;
 
-     keys = [{
+   keys = [{
        fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-     }];
+   }];
    };
    ```
 
@@ -30,14 +30,14 @@
    Specifying a GitHub account ensures that you automatically:
    - get invited to the @NixOS/nixpkgs-maintainers team ;
    - once you are part of the @NixOS org, OfBorg will request you review
-     pull requests that modify a package for which you are a maintainer.
+   pull requests that modify a package for which you are a maintainer.
 
    `handle == github` is strongly preferred whenever `github` is an acceptable attribute name and is short and convenient.
 
    If `github` begins with a numeral, `handle` should be prefixed with an underscore.
    ```nix
    _1example = {
-     github = "1example";
+   github = "1example";
    };
    ```
 
@@ -20205,6 +20205,12 @@
     githubId = 56278796;
     name = "Sergio Ribera";
   };
+  serhao = {
+    name = "Sin Ser'hao";
+    email = "shobu_serhao@proton.me";
+    github = "shobu13";
+    githubId = 21972673;
+  };
   sersorrel = {
     email = "ash@sorrel.sh";
     github = "sersorrel";
diff --git a/pkgs/by-name/hy/hyprland-workspaces/package.nix b/pkgs/by-name/hy/hyprland-workspaces/package.nix
index 3e7d840bbad1..7bfb2ee0611c 100644
--- a/pkgs/by-name/hy/hyprland-workspaces/package.nix
+++ b/pkgs/by-name/hy/hyprland-workspaces/package.nix
@@ -22,7 +22,11 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/FieldofClay/hyprland-workspaces";
     license = licenses.mit;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ kiike donovanglover ];
+    maintainers = with maintainers; [
+      kiike
+      donovanglover
+      serhao
+    ];
     mainProgram = "hyprland-workspaces";
   };
-}
\ No newline at end of file
+}
