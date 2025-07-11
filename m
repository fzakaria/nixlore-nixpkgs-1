From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update .gitattributes
Date: Fri, 11 Jul 2025 14:35:49 +0000
Message-ID: <424336.patch.0296ededd054@nixpkgs.nixlore.dev>
In-Reply-To: <424336@nixpkgs.nixlore.dev>
References: <424336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424336/commits/0296ededd054ab6e0150a7db6fdad89df72b2b98
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitattributes | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.gitattributes b/.gitattributes
index 9b09a65c4fa4..6f006049e92d 100644
--- a/.gitattributes
+++ b/.gitattributes
@@ -30,11 +30,11 @@ ci/OWNERS linguist-language=CODEOWNERS
 # - `text=auto` means "Git should try to work out if this file is a text file.
 #   If it is, it should do the line-ending munging as for `text`, and if it
 #   isn't, it should leave the file alone."
-# - `eol=lf` or `eol=crlf` means "Ignore any local configuration about how line
+# - `eol=lf` means "Ignore any local configuration about how line
 #   endings normally work on this platform. This file should always and only
 #   have LF line endings in the repo (so if there's a CR in the repo, it's
 #   meant to be there in addition to any end-of-line mark), and the selected
-#   attribute is how the file should appear in the working directory.
+#   attribute is how the file should appear in the working directory."
 #
 # See https://github.com/NixOS/nixpkgs/issues/423762 for historical context.
 * text=auto eol=lf
