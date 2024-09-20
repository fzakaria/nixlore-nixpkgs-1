From: "Kyle Petryszak" <6314611+ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add ProjectInitiative
Date: Fri, 20 Sep 2024 06:15:08 +0000
Message-ID: <343193.patch.27c91c01fbe0@nixpkgs.nixlore.dev>
In-Reply-To: <343193@nixpkgs.nixlore.dev>
References: <343193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343193/commits/27c91c01fbe04d824d71e5d90b4237d9766cc778
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 76b71695f139..14655adacdfb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16908,6 +16908,12 @@
     githubId = 406946;
     name = "Valentin Lorentz";
   };
+  projectinitiative = {
+    name = "ProjectInitiative";
+    github = "ProjectInitiative";
+    githubId = 6314611;
+    keys = [ { fingerprint = "EEC7 53FC EAAA FD9E 4DC0  9BB5 CAEB 4185 C226 D76B"; } ];
+  };
   prominentretail = {
     email = "me@jakepark.me";
     github = "ProminentRetail";
