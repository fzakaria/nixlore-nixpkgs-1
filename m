From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: Add treewide reformat pass 1 for master,staging{,-next}
Date: Wed, 26 Jun 2024 01:22:50 +0000
Message-ID: <322537.patch.bb8192d2b723@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537/commits/bb8192d2b72339c75c89c31ac2eac113415f29dc
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By committing all of these together on master, we don't need to deal
with a merge conflict of this file once staging/staging-next is merged together.
---
 .git-blame-ignore-revs | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index c3ca7bf19112..8cc0c8caba0e 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -215,3 +215,9 @@ adb9714bd909df283c66bbd641bd631ff50a4260
 
 # treewide: incus packages
 9ab59bb5fb943ad6740f64f5a79eae9642fb8211
+
+# treewide nixfmt reformat pass 1, master, staging and staging-next
+4f0dadbf38ee4cf4cc38cbc232b7708fddf965bc
+667d42c00d566e091e6b9a19b365099315d0e611
+84d4f874c2bac9f3118cb6907d7113b3318dcb5e
+
