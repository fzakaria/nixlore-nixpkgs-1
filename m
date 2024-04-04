From: "DS" <commits@sidhion.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: make prompts unselectable on the manuals
Date: Thu, 04 Apr 2024 05:07:57 +0000
Message-ID: <301439.patch.14d67caaa440@nixpkgs.nixlore.dev>
In-Reply-To: <301439@nixpkgs.nixlore.dev>
References: <301439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301439/commits/14d67caaa44054578d0780b82216bb502dad61be
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/style.css | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/doc/style.css b/doc/style.css
index fddf4f4823c7..9cd0a0feb3a8 100644
--- a/doc/style.css
+++ b/doc/style.css
@@ -414,3 +414,12 @@ div.appendix .informaltable th,
 div.appendix .informaltable td {
     padding: 0.5rem;
 }
+
+/*
+  This relies on highlight.js applying certain classes on the prompts.
+  For more details, see https://highlightjs.readthedocs.io/en/latest/css-classes-reference.html#stylable-scopes
+*/
+.hljs-meta.prompt_ {
+    user-select: none;
+    -webkit-user-select: none;
+}
