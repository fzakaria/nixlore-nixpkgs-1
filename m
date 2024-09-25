From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] file .git-blame-ignore-revs: add "fetchurl: nixfmt-rfc-style"
Date: Wed, 25 Sep 2024 00:47:39 +0000
Message-ID: <344330.patch.3b5971e7a306@nixpkgs.nixlore.dev>
In-Reply-To: <344330@nixpkgs.nixlore.dev>
References: <344330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344330/commits/3b5971e7a306482771178dd89d71ae2754406c49
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8922ab37e1f5..8a25858cfd6a 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -171,3 +171,6 @@ cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
 
 # nixos/kanidm: inherit lib, nixfmt
 8f18393d380079904d072007fb19dc64baef0a3a
+
+# fetchurl: nixfmt-rfc-style
+ce21e97a1f20dee15da85c084f9d1148d84f853b
