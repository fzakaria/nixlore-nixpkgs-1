From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tbb
Date: Mon, 11 Dec 2023 22:35:47 +0000
Message-ID: <273656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build tbb

### Build log
error: hash mismatch in fixed-output derivation '/nix/store/0gxik5jc7k2pbh4kfac7ikmsv7b1jd3v-aarch64-darwin.patch.drv':
         specified: sha256-JXqrFPCb3q1vfxk752tQu7HhApCB4YH2LoVnGRwmspk=
            got:    sha256-ZAWzx/NOenTDBWt58sm9qEG4zC++92Xs2eSjxhGwZ4U=
error: 1 dependencies of derivation '/nix/store/fda6818m9pbkg5wdslp7wxapjaa6zdql-tbb-2020.3.drv' failed to build

### Notify maintainers
@thoughtpolice @tmarkus 

### Metadata
can't send because gcc wants to be built on my laptop o_O

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273656
