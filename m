From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.gst-python 1.26.0 (Darwin)
Date: Thu, 08 May 2025 08:53:43 +0000
Message-ID: <405167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405167
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```
nix build -Lf. python312Packages.gst-python
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/294849623

### Relevant log output

```console
Summary of Failures:

1/4 Test gst          TIMEOUT        30.08s   killed by signal 15 SIGTERM
2/4 Test fundamentals TIMEOUT        30.08s   killed by signal 15 SIGTERM
3/4 Test plugins      TIMEOUT        30.07s   killed by signal 15 SIGTERM
4/4 Test analytics    TIMEOUT        30.06s   killed by signal 15 SIGTERM
```

### Additional context

ZHF?

- https://github.com/NixOS/nixpkgs/issues/403336

### System metadata

Irrelevant?

### Notify maintainers

None :(

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405167
