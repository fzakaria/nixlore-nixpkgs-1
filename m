From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] git-blame-ignore-revs: add mattermost-desktop formatting commit
Date: Mon, 16 Sep 2024 10:36:03 +0000
Message-ID: <342267.patch.5edb5f7e8c8d@nixpkgs.nixlore.dev>
In-Reply-To: <342267@nixpkgs.nixlore.dev>
References: <342267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342267/commits/5edb5f7e8c8d73b8323017f50c18bcc3416643e1
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 8922ab37e1f5..b6cbbf001c3f 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -171,3 +171,6 @@ cffc27daf06c77c0d76bc35d24b929cb9d68c3c9
 
 # nixos/kanidm: inherit lib, nixfmt
 8f18393d380079904d072007fb19dc64baef0a3a
+
+# mattermost-desktop: format with nixfmt-rfc-style (#342267)
+1f9377543b1568f056d5bd9f88399c8583512bf3
