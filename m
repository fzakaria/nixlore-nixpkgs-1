From: "Thomas Eizinger" <thomas@eizinger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add rebase-editor
Date: Tue, 19 Dec 2023 10:48:47 +0000
Message-ID: <275379.patch.c9ff30962c0c@nixpkgs.nixlore.dev>
In-Reply-To: <275379@nixpkgs.nixlore.dev>
References: <275379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275379/commits/c9ff30962c0cd7487daca4be35ba77a41d2ce1e5
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index df6dc59e3c11..9165941e355e 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -205,6 +205,7 @@
 , "purs-tidy"
 , "purty"
 , "pyright"
+, "rebase-editor"
 , "remod-cli"
 , "reveal.js"
 , "rimraf"
