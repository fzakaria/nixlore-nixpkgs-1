From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: fix newlines
Date: Mon, 20 May 2024 10:01:34 +0000
Message-ID: <313095.patch.4e40f81c9ee8@nixpkgs.nixlore.dev>
In-Reply-To: <313095@nixpkgs.nixlore.dev>
References: <313095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313095/commits/4e40f81c9ee8ffea03ce81fbe5b7e7a4e5ecf235
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/facts/default.nix                               | 2 +-
 .../facts/generators/python-interpreter-table/content.md        | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/doc-support/facts/default.nix b/doc/doc-support/facts/default.nix
index 8226da0fe20e..b6f3346432da 100644
--- a/doc/doc-support/facts/default.nix
+++ b/doc/doc-support/facts/default.nix
@@ -68,4 +68,4 @@ in {
     concatStringsSep
       "\n"
       (map substituteInPlaceFactFn facts);
-}
\ No newline at end of file
+}
diff --git a/doc/doc-support/facts/generators/python-interpreter-table/content.md b/doc/doc-support/facts/generators/python-interpreter-table/content.md
index 7773820b8535..967f37fbefc5 100644
--- a/doc/doc-support/facts/generators/python-interpreter-table/content.md
+++ b/doc/doc-support/facts/generators/python-interpreter-table/content.md
@@ -7,4 +7,4 @@
 | python312  |                 | CPython 3.12 |
 | python313  |                 | CPython 3.13 |
 | pypy27     | pypy2, pypy     | PyPy2.7 |
-| pypy39     | pypy3           | PyPy 3.9 |
\ No newline at end of file
+| pypy39     | pypy3           | PyPy 3.9 |
