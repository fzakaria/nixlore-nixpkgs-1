From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Thu, 19 Sep 2024 07:53:09 +0000
Message-ID: <342978.patch.5271060e28d2@nixpkgs.nixlore.dev>
In-Reply-To: <342978@nixpkgs.nixlore.dev>
References: <342978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342978/commits/5271060e28d2c30e52ef2eb16b961728ee4d3688
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/README.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/README.md b/doc/README.md
index 63e50a97a768..534fc92de5a8 100644
--- a/doc/README.md
+++ b/doc/README.md
@@ -11,9 +11,11 @@ This directory houses the sources files for the Nixpkgs reference manual.
 > We are actively working to generate **all** reference documentation from the [doc-comments](https://github.com/NixOS/rfcs/blob/master/rfcs/0145-doc-strings.md) present in code.
 > This also provides the benefit of using `:doc` in the `nix repl` to view reference documentation locally on the fly.
 
-For reference documentation prefer Markdown files and code comments in the source code if supported yet.
+For documentation only relevant for contributors, use Markdown files next to the source and regular code comments.
 
-> We'are actively soliciting feedback for missing support. If your case is not supported open an issue starting with `Doc:`
+> [!TIP]
+> Feedback for improving support for parsing and rendering doc-comments is highly appreciated.
+> [Open an issue](https://github.com/NixOS/nixpkgs/issues/new?labels=6.topic%3A+documentation&title=Doc%3A+) to request bugfixes or new features.
 
 Rendered documentation:
 - [Unstable (from master)](https://nixos.org/manual/nixpkgs/unstable/)
