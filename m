From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-blame-ignore-revs: add python-packages sorting
Date: Mon, 24 Mar 2025 14:13:13 +0000
Message-ID: <392717.patch.e6f677f427f7@nixpkgs.nixlore.dev>
In-Reply-To: <392717@nixpkgs.nixlore.dev>
References: <392717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392717/commits/e6f677f427f77121b684d1e01ad5fab1d4b21f23
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 7c57d02f8639..37484899b627 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -244,3 +244,6 @@ da9a092c34cef6947d7aee2b134f61df45171631
 
 # python-packages: format with nixfmt-rfc-style
 5f6f5e13ae0b6960cbf1be8aeb3d0048285a08d1
+
+# python-packages: sort with keep-sorted
+fd14c067813572afc03ddbf7cdedc3eab5a59954
