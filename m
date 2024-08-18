From: "ZanovelloAlberto" <ZanovelloAlberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tree-sitter-grammars
Date: Sun, 18 Aug 2024 14:44:45 +0000
Message-ID: <335624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335624
X-GitHub-Login: ZanovelloAlberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Im tring to build a project with zig, when i pass the library named 'parser' for

tree-sitter-grammars.tree-sitter-json it says that it does not recognize the format becouse the '.so' extension is missing

### Proposal
https://github.com/NixOS/nixpkgs/blob/c3d4ac725177c030b1e289015989da2ad9d56af0/pkgs/development/tools/parsing/tree-sitter/grammar.nix#L55C8-L55C14

change the output from `parser` to `parser.so`

PS:
im stilly trying to look into zig compiler options if i can pass a flag or something but i think that the error is here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335624
