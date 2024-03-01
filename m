From: "Maximilian Bosch" <mb@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add osnyx & ma27 to team flyingcircus
Date: Fri, 01 Mar 2024 11:01:16 +0000
Message-ID: <292533.patch.01317be8d084@nixpkgs.nixlore.dev>
In-Reply-To: <292533@nixpkgs.nixlore.dev>
References: <292533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292533/commits/01317be8d084b958528d2a5d0944c7a70b674a05
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 2 ++
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b27cf6166f6a..087dbc62a8ad 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14479,6 +14479,12 @@
     githubId = 111265;
     name = "Ozan Sener";
   };
+  osnyx = {
+    email = "os@flyingcircus.io";
+    github = "osnyx";
+    githubId = 104593071;
+    name = "Oliver Schmidt";
+  };
   ostrolucky = {
     email = "gabriel.ostrolucky@gmail.com";
     github = "ostrolucky";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d43d6e975a81..18c1a25a54a8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -302,6 +302,8 @@ with lib.maintainers; {
       dpausp
       frlan
       leona
+      osnyx
+      ma27
     ];
     scope = "Team for Flying Circus employees who collectively maintain packages.";
     shortName = "Flying Circus employees";
