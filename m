From: "Ryan Lynch" <rynplynch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ran update script, keeping only org parser
Date: Thu, 01 May 2025 21:22:24 +0000
Message-ID: <403455.patch.7b99054f3796@nixpkgs.nixlore.dev>
In-Reply-To: <403455@nixpkgs.nixlore.dev>
References: <403455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403455/commits/7b99054f3796988fc82f8b14b9b636b404a1260e
X-GitHub-Login: rynplynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter/grammars/tree-sitter-org-nvim.json   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-org-nvim.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-org-nvim.json
index 817231cc8425..f1b94f4d96bc 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-org-nvim.json
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-org-nvim.json
@@ -1,10 +1,10 @@
 {
-  "url": "https://github.com/milisims/tree-sitter-org",
-  "rev": "64cfbc213f5a83da17632c95382a5a0a2f3357c1",
-  "date": "2023-06-19T18:05:11-04:00",
-  "path": "/nix/store/9hdl3i24q6af6wxmkg89ww4rwkl45la7-tree-sitter-org",
-  "sha256": "1l62p4a3b22pa7b5mzmy497pk5b8w01hx6zinfwpbnzg2rjdwkgz",
-  "hash": "sha256-/03eZBbv23W5s/GbDgPgaJV5TyK+/lrWUVeINRS5wtA=",
+  "url": "https://github.com/nvim-orgmode/tree-sitter-org",
+  "rev": "db4d09b6e15e1484804ca2f7b49e38024ebf7f2a",
+  "date": "2025-02-28T21:35:19+01:00",
+  "path": "/nix/store/7dq4x7gmpch91wmygp9sw9cj4qimw0nz-tree-sitter-org",
+  "sha256": "1yw4f4gd80dg9cc5m1d7abl22psgkssbxa2nrb7v5ay4zc0b3s7r",
+  "hash": "sha256-+eixAPvEq7LPylaovrSeT18h6FKnhVoYS68B1B5xhPs=",
   "fetchLFS": false,
   "fetchSubmodules": false,
   "deepClone": false,
