From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] test ideas
Date: Wed, 14 Aug 2024 17:55:24 +0000
Message-ID: <334680.patch.514b6b09b61d@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/514b6b09b61d6fa3f17d0adf9fd867badec3d022
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index b87363c866c6..dfb1d91cd6f2 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -185,6 +185,11 @@ checkConfigError "attribute 'age' in selection path 'config.people.alice.age' no
 # record optional field with definition
 checkConfigOutput '^27$' config.people.mike.age ./declare-record-optional-field.nix ./define-record-mike.nix
 
+#TODO:
+# - test empty definitions
+# - test neseted records
+# - test nested optional records
+# - etc?
 
 
 if false; then
