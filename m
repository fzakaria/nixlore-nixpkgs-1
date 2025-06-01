From: "samip5" <samip5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nheko: libcurl is not build properly with it
Date: Sun, 01 Jun 2025 11:48:50 +0000
Message-ID: <412915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412915
X-GitHub-Login: samip5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (23.05)

### Describe the bug

It seems that when one installs nheko, libcurl is not build with proper options as it's unable to talk to any server.

### Steps to reproduce

Just install it and try to login

### Expected behaviour

I expected it to work properly

### Screenshots

_No response_

### Relevant log output

```console
[2025-06-01 14:42:22.805] [net] [error] Autodiscovery failed. Unknown error when requesting .well-known. (connection: A requested feature, protocol or option was not found built-in in this libcurl due to a build-time decision.)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250528.96ec055`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - channels(sky): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/2q205l7a46885nq31vvji40m30bygzzj-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/412915
