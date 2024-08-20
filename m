From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nwg-look: remove unreferenced go.mod
Date: Tue, 20 Aug 2024 10:16:07 +0000
Message-ID: <336037.patch.a80ece9fe366@nixpkgs.nixlore.dev>
In-Reply-To: <336037@nixpkgs.nixlore.dev>
References: <336037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336037/commits/a80ece9fe36626b885c4cf5682c4813df2e4a126
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was never used, unsure why it exists.

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/applications/misc/nwg-look/go.mod | 10 ----------
 1 file changed, 10 deletions(-)
 delete mode 100644 pkgs/applications/misc/nwg-look/go.mod

diff --git a/pkgs/applications/misc/nwg-look/go.mod b/pkgs/applications/misc/nwg-look/go.mod
deleted file mode 100644
index 1f40d0a94fbd..000000000000
--- a/pkgs/applications/misc/nwg-look/go.mod
+++ /dev/null
@@ -1,10 +0,0 @@
-module github.com/nwg-piotr/nwg-look
-
-go 1.22
-
-require (
-	github.com/gotk3/gotk3 v0.6.3
-	github.com/sirupsen/logrus v1.9.3
-)
-
-require golang.org/x/sys v0.17.0 // indirect
