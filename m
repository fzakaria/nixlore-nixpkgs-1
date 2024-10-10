From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] .editorconfig: Set line ending to CRLF
Date: Thu, 10 Oct 2024 00:39:21 +0000
Message-ID: <347626.patch.ddd922a32325@nixpkgs.nixlore.dev>
In-Reply-To: <347626@nixpkgs.nixlore.dev>
References: <347626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347626/commits/ddd922a32325a0d9237e8f2eb43b3955923a6d5a
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff --git a/.editorconfig b/.editorconfig
index 1d2259154e48..60f8659fdf79 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -6,7 +6,7 @@ root = true

 # Unix-style newlines with a newline ending every file, utf-8 charset
 [*]
-end_of_line = lf
+end_of_line = crlf
 insert_final_newline = true
 trim_trailing_whitespace = true
 charset = utf-8
---
 .editorconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.editorconfig b/.editorconfig
index 1d2259154e48..60f8659fdf79 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -6,7 +6,7 @@ root = true
 
 # Unix-style newlines with a newline ending every file, utf-8 charset
 [*]
-end_of_line = lf
+end_of_line = crlf
 insert_final_newline = true
 trim_trailing_whitespace = true
 charset = utf-8
