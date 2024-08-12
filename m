From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs.writers: improve documentation on {makeScriptWriter,makeScriptWriterBin}
Date: Mon, 12 Aug 2024 16:11:36 +0000
Message-ID: <334176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334176
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is a follow-up PR to
- #333270

I saw the PR go through while I was out camping, and had a few editorial suggestions.

- [x] Name the function in the introductory sentence.
- [x] Simplify by removing "being built" or "generic function". None of this adds to the documentation.
- [x] Add links to relevant Wikipedia pages and nixpkgs-manual pages.
- [x] Consistently add periods at the end of sentences.
- [x] Wrap a few non-documentation comments.

## Things done

- [x] Tested that the Nix parsed output was the same on both this branch and master, showing that only the comments changed. 
  ```
  $ nix-instantiate --parse pkgs/build-support/writers/scripts.nix | sha256sum
  ef0f47d01ae268cd1f16e536b168813f44abbe6278d253a7ee115a83c3cbcc6a  -
  $ git checkout master
  $ nix-instantiate --parse pkgs/build-support/writers/scripts.nix | sha256sum
  ef0f47d01ae268cd1f16e536b168813f44abbe6278d253a7ee115a83c3cbcc6a  -
  ```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334176
base-commit: e66d58c7ca4dcf04a1f25956f8d71975eccb28c7
