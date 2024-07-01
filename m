From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .git-blame-ignore-revs: add vscode extension reformatting
Date: Mon, 01 Jul 2024 13:55:18 +0000
Message-ID: <323813.patch.40d47d0c1ed8@nixpkgs.nixlore.dev>
In-Reply-To: <323813@nixpkgs.nixlore.dev>
References: <323813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323813/commits/40d47d0c1ed805799207416d9c0854dfd6910db0
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index d5a51e53d10d..7d9dde972481 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -126,3 +126,6 @@ c759efa5e7f825913f9a69ef20f025f50f56dc4d
 bf995e3641950f4183c1dd9010349263dfa0123b
 755b915a158c9d588f08e9b08da9f7f3422070cc
 f8c4a98e8e138e21353a2c33b90db3359f539b37
+
+# vscode-extensions.*: format with nixfmt (RFC 166)
+7bf9febfa6271012b1ef86647a3a06f06875fdcf
