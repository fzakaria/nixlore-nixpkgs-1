From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: improve the look of terms in definition lists
Date: Thu, 23 May 2024 06:58:25 +0000
Message-ID: <313891.patch.b60f496f5e0e@nixpkgs.nixlore.dev>
In-Reply-To: <313891@nixpkgs.nixlore.dev>
References: <313891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313891/commits/b60f496f5e0e78386db4485f27d1440771423596
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/doc/style.css b/doc/style.css
index 5bc587a6ee30..f517733be972 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -431,6 +431,11 @@ div.appendix .informaltable td {
     padding: 0.5rem;
 }
 
+div.book .variablelist .term,
+div.appendix .variablelist .term {
+    font-weight: 500;
+}
+
 /*
   This relies on highlight.js applying certain classes on the prompts.
   For more details, see https://highlightjs.readthedocs.io/en/latest/css-classes-reference.html#stylable-scopes
