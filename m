From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/kanidm: inherit lib, nixfmt
Date: Mon, 26 Aug 2024 18:26:08 +0000
Message-ID: <337527.patch.6e97b254e55c@nixpkgs.nixlore.dev>
In-Reply-To: <337527@nixpkgs.nixlore.dev>
References: <337527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337527/commits/6e97b254e55cf4176fcc64dfabc8c1fc3facdbb1
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 480cba954acd..8922ab37e1f5 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -168,3 +168,6 @@ fc7a83f8b62e90de5679e993d4d49ca014ea013d
 
 # nrr: format with nixfmt-rfc-style (#334578)
 cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
+
+# nixos/kanidm: inherit lib, nixfmt
+8f18393d380079904d072007fb19dc64baef0a3a
