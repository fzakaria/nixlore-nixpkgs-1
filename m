From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitignore: add .helix config directory
Date: Mon, 10 Jun 2024 06:34:19 +0000
Message-ID: <318712.patch.9cd5b7a85dbe@nixpkgs.nixlore.dev>
In-Reply-To: <318712@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712/commits/9cd5b7a85dbece7a8f4b520dfec2a506ef4f5530
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitignore b/.gitignore
index 2753c9073832..e9db2abd3c1e 100644
--- a/.gitignore
+++ b/.gitignore
@@ -7,6 +7,7 @@
 .idea/
 .nixos-test-history
 .vscode/
+.helix/
 outputs/
 result-*
 result
