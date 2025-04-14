From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages.hardhat: init
Date: Mon, 14 Apr 2025 05:21:56 +0000
Message-ID: <398498.patch.b13443f5ca08@nixpkgs.nixlore.dev>
In-Reply-To: <398498@nixpkgs.nixlore.dev>
References: <398498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398498/commits/b13443f5ca0889a3dbdc813417ffe39af2f06bc0
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 546c9aa642d3..c423eaeb97f6 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -91,6 +91,7 @@
 , "makam"
 , "gulp"
 , "gulp-cli"
+, "hardhat"
 , "he"
 , "hs-airdrop"
 , "imapnotify"
