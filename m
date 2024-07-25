From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gptscript: can't run github.com/gptscript-ai/cli-demo: exit status 127: Could not start dynamically linked executable: /home/bbigras/.cache/gptscript/repos/runtimes/python/e70912682cd3fb7144fa24b326ab2a02c02e9dcd407baecb24d7608303a14e92.download/python/bin/python3
Date: Thu, 25 Jul 2024 05:16:23 +0000
Message-ID: <329824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329824
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Any way to use our own binaries?
```sh
❯ gptscript github.com/gptscript-ai/cli-demo
2024/07/25 01:08:38 exit status 127: Could not start dynamically linked executable: /home/bbigras/.cache/gptscript/repos/runtimes/python/e70912682cd3fb7144fa24b326ab2a02c02e9dcd407baecb24d7608303a14e92.download/python/bin/python3
NixOS cannot run dynamically linked executables intended for generic                                                                                      linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `gptscript github.com/gptscript-ai/cli-demo`

### Expected behavior

### Screenshots

### Additional context

### Notify maintainers

@JamieMagee

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.0, NixOS, 24.11 (Vicuna), 24.11.20240721.68c9ed8`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-lixpre20240527-0b91a4b`
 - nixpkgs: `not found`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329824
