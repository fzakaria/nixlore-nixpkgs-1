From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: docs (aarch64-darwin, sandbox issue)
Date: Thu, 11 Jul 2024 20:46:12 +0000
Message-ID: <326380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326380
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't build the docs on `aarch64-darwin`. I searched but may have missed a previous discussion or open issue.

### Steps To Reproduce

`nix-build doc`

### Build log

https://gist.github.com/n8henrie/2eaf4776c6f0acfa8319fc6670f7d57d

### Additional context

Projects often encourage users to contribute to documentation, especially if they are less technically inclined or less familiar with a project but eager to pitch in.

If feasible, I think it would make sense to facilitate building the `nixpkgs` documentation on `darwin`, possibly opening up contributions from a whole new group of users.

### Notify maintainers

@NixOS/documentation-team 
@NixOS/darwin-maintainers 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.6`
 - channels(n8henrie): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/h5m0sr1l5cwqga83zfdm7qbbrnm1iill-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326380
