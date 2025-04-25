From: "CarterLi" <CarterLi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastfetch: reduce hard dependencies
Date: Fri, 25 Apr 2025 11:29:01 +0000
Message-ID: <401717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401717
X-GitHub-Login: CarterLi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The only **hard dependencies** of fastfetch are **glibc** and **yyjson** (with `ENABLE_SYSTEM_YYJSON` enabled). Others are optional but should not be installed by default. Some packages, such as `opencl-headers`, are build time dependencies but should never ask users to install them.

### Steps to reproduce

`nix-shell -p fastfetch`

### Expected behaviour

Installs `fastfetch` and `yyjson` only

### Screenshots

![Image](https://github.com/user-attachments/assets/2b548d53-6c4c-48a6-a3f2-b145b10f2922)

### Relevant log output

```console
N/A
```

### Additional context

https://github.com/NotAShelf/microfetch/issues/18 

### System metadata

N/A

### Notify maintainers

@khaneliman @luftmensch-luftmensch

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401717
