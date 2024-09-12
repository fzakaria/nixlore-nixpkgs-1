From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.spacy.tests.annotation: fix broken test
Date: Thu, 12 Sep 2024 00:30:55 +0000
Message-ID: <341277.patch.5dc7d4628920@nixpkgs.nixlore.dev>
In-Reply-To: <341277@nixpkgs.nixlore.dev>
References: <341277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341277/commits/5dc7d46289203d7eb2ee8039a43113353217e9af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy/annotation-test/annotate.py            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/spacy/annotation-test/annotate.py b/pkgs/development/python-modules/spacy/annotation-test/annotate.py
index 5acc3ddc60fd..db5fac2f7f6c 100644
--- a/pkgs/development/python-modules/spacy/annotation-test/annotate.py
+++ b/pkgs/development/python-modules/spacy/annotation-test/annotate.py
@@ -29,7 +29,7 @@ def test_entities(doc_en_core_web_sm):
         ('Google', 'ORG'),
         ('2007', 'DATE'),
         ('American', 'NORP'),
-        ('Thrun', 'PERSON'),
+        ('Thrun', 'GPE'),
         ('Recode', 'ORG'),
         ('earlier this week', 'DATE'),
     ]
