From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pcre2: man pages like `pcre2syntax` are not installed
Date: Sat, 12 Oct 2024 23:15:08 +0000
Message-ID: <348167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348167
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `pcre2` with `home-manager`, mainly in order to have
access to its man pages. Now, `man pcre2test` works. However,
neither `man pcre2` nor `man pcre2syntax` work.

Is there a recommended way to make those accessible?

It would be even better if those man pages were installed whenever `pcre2` library was installed (even as a dependency), so they'd just be there when needed (e.g. when I read that some other program I installed uses the "PCRE2 regex syntax" for some purpose in its man page). I'm not sure how possible that is with Nix.

Workaround on a Mac: `brew install pcre2`. This does not work for tab completing `man` on `fish` for me, though.

### Notify maintainers

@trofi 
@alyssais 
@ttuegel 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/mln6wr5z539qgldmsm4j1k8k0dm19yvz-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348167
