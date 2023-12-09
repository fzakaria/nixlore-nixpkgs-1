From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] maintainers/scripts: Document this is not a stable interfact to nixpkgs
Date: Sat, 09 Dec 2023 13:52:28 +0000
Message-ID: <273140.patch.aaf7144b7291@nixpkgs.nixlore.dev>
In-Reply-To: <273140@nixpkgs.nixlore.dev>
References: <273140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273140/commits/aaf7144b7291cddda1be3ae014e6ad1d9576b2cb
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 maintainers/scripts/README.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/README.md b/maintainers/scripts/README.md
index 394dc723d017..dc965f912f57 100644
--- a/maintainers/scripts/README.md
+++ b/maintainers/scripts/README.md
@@ -2,6 +2,7 @@
 
 This folder contains various executable scripts for nixpkgs maintainers,
 and supporting data or nixlang files as needed.
+These scripts generally aren't a stable interface and may changed or be removed.
 
 What follows is a (very incomplete) overview of available scripts.
 
