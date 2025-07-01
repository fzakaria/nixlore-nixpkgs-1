From: "stefan-matic" <stefan-matic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: viber: missing shared library libxml2
Date: Tue, 01 Jul 2025 09:30:17 +0000
Message-ID: <421440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421440
X-GitHub-Login: stefan-matic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Viber is no longer working on the lastest update. After instaling, running it yields an error 

`$HOME/.nix-profile/bin/viber: error while loading shared libraries: libxml2.so.2: cannot open shared object file: No such file or directory`

I've tried adding the [libxml2 package](https://search.nixos.org/packages?channel=unstable&show=libxml2&from=0&size=50&sort=relevance&type=packages&query=+libxml2) but got the same error

### Steps to reproduce

1. Install viber
2. Run via terminal
3. Get error 

### Expected behaviour

I guess it should include the shared library in the viber pkg?

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ export NIXPKGS_ALLOW_UNFREE=1
❯ nix-shell -p viber

[nix-shell:~]$ viber
/nix/store/0731kdmbav544k2zsgwmm084d9p1zrcx-viber-23.2.0.3/bin/viber: error while loading shared libraries: libxml2.so.2: cannot open shared object file: No such file or directory

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/421440
