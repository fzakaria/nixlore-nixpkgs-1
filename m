From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: tree-sitter html grammar
Date: Fri, 22 Nov 2024 14:44:38 +0000
Message-ID: <358157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358157
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all!

The html parser is very behind, which is causing SIGSEGV crash in neovim and emacs.
1. https://github.com/tree-sitter/tree-sitter-html/issues/102
2. https://yhetil.org/emacs-bugs/87y13uuk79.fsf@cassou.me/

The amaanq also suggest to update parser grammar.

@DamienCassou tagging you since you take care of tree sitter and grammar for emacs. Since you also faced the issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358157
