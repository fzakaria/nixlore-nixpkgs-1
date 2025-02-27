From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.perl540Packages.XMLParser
Date: Thu, 27 Feb 2025 02:52:04 +0000
Message-ID: <385452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385452
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.perl540Packages.XMLParser`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
XML-Parser> building '/nix/store/89kmz5wnxcnl99lch3xriyxj21sybf0k-perl5.40.0-XML-Parser-2.46-aarch64-unknown-linux-gnu.drv'
XML-Parser> Running phase: unpackPhase
XML-Parser> unpacking source archive /nix/store/qmfwv8kx7dxihx6x47lcs5qnfq1x6m9w-XML-Parser-2.46.tar.gz
XML-Parser> source root is XML-Parser-2.46
XML-Parser> setting SOURCE_DATE_EPOCH to timestamp 1569302874 of file "XML-Parser-2.46/MANIFEST"
XML-Parser> Running phase: patchPhase
XML-Parser> applying patch /nix/store/qhmvfms1yjagdi8981n1chpxx88xhg9y-xml-parser-0001-HACK-Assumes-Expat-paths-are-good.patch
XML-Parser> patching file Makefile.PL
XML-Parser> substituteStream() in derivation perl5.40.0-XML-Parser-2.46-aarch64-unknown-linux-gnu: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file '
Expat/Makefile.PL')
XML-Parser> Running phase: updateAutotoolsGnuConfigScriptsPhase
XML-Parser> Running phase: configurePhase
XML-Parser> patching ./samples/xmlcomments...
XML-Parser> patching ./samples/canonical...
XML-Parser> patching ./samples/xmlstats...
XML-Parser> patching ./samples/xmlfilter...
XML-Parser> patching ./t/decl.t...
XML-Parser> patching ./t/parament.t...
XML-Parser> patching ./t/external_ent.t...
XML-Parser> Couldn't find your C compiler
XML-Parser> Compilation failed in require at Makefile.PL line 4.
XML-Parser> BEGIN failed--compilation aborted at Makefile.PL line 4.
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.15, NixOS, 25.05 (Warbler), 25.05.20250219.f0d609c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s8jplygwghd8lazaa5rm8c6z32r5siyz-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385452
