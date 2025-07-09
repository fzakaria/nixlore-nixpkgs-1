From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/containers: unable to set CPULimit or MemoryLimit using systemd.resource-control
Date: Wed, 09 Jul 2025 17:20:21 +0000
Message-ID: <423844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423844
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I want to be able to set regular cgroup attributes on containers. using the nixos containers that utilize systemd-nspawn, this is facilitated through systemd.resource-control.

### Steps to reproduce

Use containers.

### Expected behaviour

Limit CPU time to 2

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

@lopter @r-vdp @jbgi @SuperSandro2000 @ck3d @felbinger 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423844
