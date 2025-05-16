From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chickenPackages.chickenEggs: meta.homepage is unreachable
Date: Fri, 16 May 2025 15:07:14 +0000
Message-ID: <407648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407648
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `meta.homepage` value for all chicken eggs is constucted as follows:
https://github.com/NixOS/nixpkgs/blob/adaa24fbf46737f3f1b5497bf64bae750f82942e/pkgs/development/compilers/chicken/5/default.nix#L43

However this no longer a valid link.
If we look at the waybackmachine, we can see that somewhere in the middle of March 2025 the usual endpoint was shut down.
https://web.archive.org/web/20250000000000*/https://code.call-cc.org/cgi-bin/gitweb.cgi

I don't know what the new value should be, I just wanted to bring this to attention, in case it was not known before

### Steps to reproduce

Try to open `meta.homepage` of any egg.
See website error

### Expected behaviour

The homepages for eggs are working

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I notice this after looking at https://repology.org/repository/nix_unstable/problems

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.26, NixOS, 25.05 (Warbler), 25.05.20250503.f21e454`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qmm7hgw60vp7vj9lma95hl329d0j3n6n-source`

### Notify maintainers

@corngood @nagy @konst-aa 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/407648
