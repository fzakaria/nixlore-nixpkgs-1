From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sympa: Add missing UnicodeUTF8 dependency
Date: Mon, 31 Mar 2025 10:50:55 +0000
Message-ID: <394868.patch.091d5d16e3ac@nixpkgs.nixlore.dev>
In-Reply-To: <394868@nixpkgs.nixlore.dev>
References: <394868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394868/commits/091d5d16e3acb159cfdfde0e15d15bafd30773ed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit af6831814d528fe0d1477eca76006c2183ac8f0d)
---
 pkgs/by-name/sy/sympa/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/sympa/package.nix b/pkgs/by-name/sy/sympa/package.nix
index bae91b64c82b..f7fdfe270c7c 100644
--- a/pkgs/by-name/sy/sympa/package.nix
+++ b/pkgs/by-name/sy/sympa/package.nix
@@ -47,6 +47,7 @@ let
       TemplateToolkit
       URI
       UnicodeLineBreak
+      UnicodeUTF8
       XMLLibXML
 
       ### Features
