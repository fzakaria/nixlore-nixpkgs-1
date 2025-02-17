From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: strip-nondeterminism: doesn't work without setting the type
Date: Mon, 17 Feb 2025 13:47:31 +0000
Message-ID: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

It worked without setting the type. But recently I noticed that it doesn't work anymore without setting the file type. Not sure if this is changed upstream or something went wrong in nixpkgs package. Some zip packages rely on it to be reproducible and the file type is not set so it may stop working for them.

### Steps to reproduce

Run `strip-nondeterminism -t zip -v some.zip` it prints `Normalizing some.zip`, run  `strip-nondeterminism -v some.zip` it doesn't print such log. It seems without `-t` it doesn't process the file.

### Expected behaviour

It works without setting the file type.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

.

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@Artturin @pSub 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/382824
