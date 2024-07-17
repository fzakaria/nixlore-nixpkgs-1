From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] .git-blame-ignore-revs: Add treewide reformat pass 1
Date: Wed, 17 Jul 2024 03:02:57 +0000
Message-ID: <327796.patch.d6719dde2660@nixpkgs.nixlore.dev>
In-Reply-To: <327796@nixpkgs.nixlore.dev>
References: <327796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327796/commits/d6719dde266060500790efaccf383ef2b27b139f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 7c6e2f2059be..5dbe2a483917 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -120,3 +120,6 @@ fb0e5be84331188a69b3edd31679ca6576edb75a
 
 # percona: apply nixfmt
 369350afcba8e6a231dd25b6a010c4e9dec713b9
+
+# treewide nixfmt reformat pass 1, master, staging and staging-next
+776b0b45a36ec8e9bcae8e8e93085dac5d8b5a3c
