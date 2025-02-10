From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] git-blame-ignore-revs: Add previous commit
Date: Mon, 10 Feb 2025 20:46:56 +0000
Message-ID: <380990.patch.49cf547427c1@nixpkgs.nixlore.dev>
In-Reply-To: <380990@nixpkgs.nixlore.dev>
References: <380990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380990/commits/49cf547427c17515d4b2c7a669ffdbe123d7eac8
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And enable use of the auto-rebase script: https://github.com/NixOS/nixpkgs/tree/master/maintainers/scripts/auto-rebase
---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index f7abffbb38bf..bfd399101269 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -248,3 +248,6 @@ da9a092c34cef6947d7aee2b134f61df45171631
 # python-packages: sort with keep-sorted
 fd14c067813572afc03ddbf7cdedc3eab5a59954
 783add849cbca228a36ffdf407e5d380dc2fe6c4
+
+# treewide format of all Nix files
+374e6bcc403e02a35e07b650463c01a52b13a7c8 # !autorebase nix-shell --run treefmt
