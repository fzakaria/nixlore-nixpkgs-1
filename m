From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: style important admonishments
Date: Wed, 04 Jun 2025 16:44:12 +0000
Message-ID: <413975.patch.0613730f2f34@nixpkgs.nixlore.dev>
In-Reply-To: <413975@nixpkgs.nixlore.dev>
References: <413975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413975/commits/0613730f2f34aa22b28fc29588cba6550412ccc5
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/style.css b/doc/style.css
index 7549ee2e1145..96b6979474db 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -325,8 +325,10 @@ div.appendix .important > :last-child {
 
 div.book .note,
 div.book .tip,
+div.book .important,
 div.appendix .note,
-div.appendix .tip {
+div.appendix .tip,
+div.appendix .important {
   color: var(--note-text-color);
   background: var(--note-background);
 }
