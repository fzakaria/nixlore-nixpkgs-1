From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.plugins: lint fixes
Date: Wed, 18 Dec 2024 19:55:58 +0000
Message-ID: <366290.patch.7fe89a853a17@nixpkgs.nixlore.dev>
In-Reply-To: <366290@nixpkgs.nixlore.dev>
References: <366290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366290/commits/7fe89a853a1704952d784a961c9be485a46b24cc
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/source/ides.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/source/ides.json b/pkgs/applications/editors/jetbrains/source/ides.json
index fddbfa3ac40c..28d9466d453d 100644
--- a/pkgs/applications/editors/jetbrains/source/ides.json
+++ b/pkgs/applications/editors/jetbrains/source/ides.json
@@ -19,4 +19,5 @@
         "restarterHash": "sha256-CnTYpYx6SoT6XaS79cm0QpIijIiPKpFh4LfiPJkByXA=",
         "mvnDeps": "pycharm_maven_artefacts.json"
     }
-}
\ No newline at end of file
+}
+
