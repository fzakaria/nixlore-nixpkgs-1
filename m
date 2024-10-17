From: "Kaleo" <kaleocheng@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nltk-data: add wordnet
Date: Thu, 17 Oct 2024 03:41:53 +0000
Message-ID: <349192.patch.73b46d8e7ff4@nixpkgs.nixlore.dev>
In-Reply-To: <349192@nixpkgs.nixlore.dev>
References: <349192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349192/commits/73b46d8e7ff4fdf7bc5fcdd6011827c7da98f9f1
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/nltk-data/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/nltk-data/default.nix b/pkgs/tools/text/nltk-data/default.nix
index a8179541c5b8..56ec586cc397 100644
--- a/pkgs/tools/text/nltk-data/default.nix
+++ b/pkgs/tools/text/nltk-data/default.nix
@@ -63,4 +63,9 @@ lib.makeScope newScope (self: {
     location = "corpora";
     hash = "sha256-8lMjW5YI8h6dHJ/83HVY2OYGDyKPpgkUAKPISiAKqqk=";
   };
+  wordnet = makeNltkDataPackage {
+    pname = "wordnet";
+    location = "corpora";
+    hash = "sha256-8lMjW5YI8h6dHJ/83HVY2OYGDyKPpgkUAKPISiAKqqk=";
+  };
 })
