From: "Immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update replace-workspace-values.py
Date: Wed, 29 Jan 2025 10:21:56 +0000
Message-ID: <377721.patch.7589fc2ddea4@nixpkgs.nixlore.dev>
In-Reply-To: <377721@nixpkgs.nixlore.dev>
References: <377721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377721/commits/7589fc2ddea4a907a971dbdb4c2fe68721551815
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/replace-workspace-values.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
index 6248df351bb4..a03bf42eae38 100644
--- a/pkgs/build-support/rust/replace-workspace-values.py
+++ b/pkgs/build-support/rust/replace-workspace-values.py
@@ -54,7 +54,7 @@ def replace_key(
                 final["optional"] = True
 
             if "package" in local_dep:
-                final["package"] = local_dep.pop("package)
+                final["package"] = local_dep.pop("package")
 
             if local_dep:
                 raise Exception(f"Unhandled keys in inherited dependency {key}: {local_dep}")
