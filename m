From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: executing 'bash': Argument list too long
Date: Sun, 31 Dec 2023 07:42:21 +0000
Message-ID: <277861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277861
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building nixos top level, `lazy-options.json` will be too long to consume.

```bash
error: executing '/nix/store/0rwyq0j954a7143p0wzd4rhycny8i967-bash-5.2-p15/bin/bash': Argument list too long
```

### Steps To Reproduce

I don't have a minimal config to generate the drv but here is an example: 

[hx8556gyspxk1r28ks3bbjmx2q7zsk93-lazy-options.json.drv.txt](https://github.com/NixOS/nixpkgs/files/13800478/hx8556gyspxk1r28ks3bbjmx2q7zsk93-lazy-options.json.drv.txt)

### Expected behavior

No Error

### Additional context

Related code: https://github.com/NixOS/nixpkgs/blob/5bc0439d70e4fb8da3fc84144216d922b7bc9f41/nixos/modules/misc/documentation.nix#L90

Not entirely sure which version is causing the failure --- used to be able to built on `nixos-23.05` but seems to be failing afterwards. Will update once find the exact hash.

### Notify maintainers

@pennae @roberth 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277861
