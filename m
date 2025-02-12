From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] .git-blame-ignore-revs: add formatting of doc-comment migrations in lib
Date: Wed, 12 Feb 2025 07:43:24 +0000
Message-ID: <381381.patch.c224c447a890@nixpkgs.nixlore.dev>
In-Reply-To: <381381@nixpkgs.nixlore.dev>
References: <381381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381381/commits/c224c447a8902814454a6575b2f6738b4a9d2823
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index b8aeaadf4141..8724f5d5c3a7 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -229,3 +229,9 @@ adb9714bd909df283c66bbd641bd631ff50a4260
 
 # tmuxPlugins sha-to-sri.py script
 516b1e74c358a9c4b06e5591f8c1a2897aad0c33
+
+# treewide: migrate comments in lib to rfc145 style
+ef85e0daa092c9eae0d32c7ce16b889728a5fbc0
+d89ad6c70e0e89aaae75e9f886878ea4e103965a
+e0fe216f4912dd88a021d12a44155fd2cfeb31c8
+80d5b411f6397d5c3e755a0635d95742f76f3c75
