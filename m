From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] sympa: Add missing UnicodeUTF8 dependency
Date: Mon, 07 Apr 2025 23:38:28 +0000
Message-ID: <396943.patch.091d5d16e3ac@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/091d5d16e3acb159cfdfde0e15d15bafd30773ed
X-GitHub-Login: b0lle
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
