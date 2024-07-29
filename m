From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] .editorconfig: accept package.json indent as is
Date: Mon, 29 Jul 2024 17:14:37 +0000
Message-ID: <330902.patch.f0f2a07aeed7@nixpkgs.nixlore.dev>
In-Reply-To: <330902@nixpkgs.nixlore.dev>
References: <330902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330902/commits/f0f2a07aeed70a38479a6ae48232a3b10b08644b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files are generally pulled automatically from the upstream
repository and shouldn't need to be modified.
---
 .editorconfig | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.editorconfig b/.editorconfig
index 8d54e327b9f9..1d2259154e48 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -44,6 +44,10 @@ indent_size = 4
 indent_size = 2
 indent_style = space
 
+# Match package.json, which are generally pulled from upstream and accept them as they are
+[package.json]
+indent_style = unset
+
 # Disable file types or individual files
 # some of these files may be auto-generated and/or require significant changes
 
