From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchCargoVendor: does not respect postPatch.
Date: Wed, 09 Apr 2025 11:21:00 +0000
Message-ID: <397337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397337
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

According to https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md, `postPatch` is suggested to add cargo.lock. However, fetchCargoVendor doesn't respect it well.

### Steps to reproduce

https://github.com/NixOS/nixpkgs/pull/397171

### Expected behaviour

Apply postPatch

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

https://github.com/NixOS/nixpkgs/commit/6902c075b76b83b3699d5f6e845df0efe14554ec

### System metadata

nixpkgs's bug.

### Notify maintainers

@TomaSajt 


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

cc @zzzsyyy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/397337
