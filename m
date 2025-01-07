From: "GnRlLeclerc" <GnRlLeclerc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.sentence-transformers
Date: Tue, 07 Jan 2025 17:34:31 +0000
Message-ID: <371864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371864
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `python312Packages.sentence-transformers` on the latest nixpkgs-unstable revision (8f3e1f807051e32d8c95cd12b9b421623850a34d as of now)

## Build log

Build Log
```
error: builder for '/nix/store/p49ay2l3hbx7ppi9yl5kr1g8l9ji7y2l-python3.12-sentence-transformers-3.3.1.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'sentence_transformers/models/tokenizer/PhraseTokenizer.py'
       > adding 'sentence_transformers/models/tokenizer/WhitespaceTokenizer.py'
       > adding 'sentence_transformers/models/tokenizer/WordTokenizer.py'
       > adding 'sentence_transformers/models/tokenizer/__init__.py'
       > adding 'sentence_transformers/readers/InputExample.py'
       > adding 'sentence_transformers/readers/LabelSentenceReader.py'
       > adding 'sentence_transformers/readers/NLIDataReader.py'
       > adding 'sentence_transformers/readers/PairedFilesReader.py'
       > adding 'sentence_transformers/readers/STSDataReader.py'
       > adding 'sentence_transformers/readers/TripletReader.py'
       > adding 'sentence_transformers/readers/__init__.py'
       > adding 'sentence_transformers-3.3.1.dist-info/LICENSE'
       > adding 'sentence_transformers-3.3.1.dist-info/METADATA'
       > adding 'sentence_transformers-3.3.1.dist-info/NOTICE.txt'
       > adding 'sentence_transformers-3.3.1.dist-info/WHEEL'
       > adding 'sentence_transformers-3.3.1.dist-info/top_level.txt'
       > adding 'sentence_transformers-3.3.1.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built sentence_transformers-3.3.1-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sentence_transformers-3.3.1-py3-none-any.whl
       >   - pillow not installed
       For full logs, run 'nix log /nix/store/p49ay2l3hbx7ppi9yl5kr1g8l9ji7y2l-python3.12-sentence-transformers-3.3.1.drv'.
error: 1 dependencies of derivation '/nix/store/nwq0agbiwq5bjgb7njshdlal1j5vwn2h-python3-3.12.8-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j540nz2bkm6g857cjnr8grn9zry5n8kv-nix-shell-env.drv' failed to build
```
## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

## Notify maintainers

@dit7ya

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371864
