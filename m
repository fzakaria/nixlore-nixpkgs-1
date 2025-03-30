From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yewtube: post() got an unexpected keyword argument 'proxies'
Date: Sun, 30 Mar 2025 10:45:38 +0000
Message-ID: <394572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394572
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I am in fact using the master branch (rev. 8e9107c1aa8be89e911d2f33eab9d2bd589509f5) of nixpkgs (through a flake), perhaps an additional option for Nixpkgs version would help (like `master` or something else, just wondering).

Currently, when starting yewtube and operating a search request or any other command, each calls ends up with the following error message:

```
Error fetching data. Possible network issue.
post() got an unexpected keyword argument 'proxies'
```

This seems related to the following yewtube issue: https://github.com/mps-youtube/yewtube/issues/1303

### Steps to reproduce

1. `nix-shell -p yewtube`
2. `yt`
3. `/something`


### Expected behaviour

I expect yewtube to be able to operate HTTP requests and fulfill its job.

### Screenshots

_No response_

### Relevant log output

```console
The version displayed by `yt` is: v2.12.1
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.20, NixOS, 25.05 (Warbler), 25.05.20250327.8e9107c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`

### Notify maintainers

@fgaz
@koral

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
GitHub: https://github.com/NixOS/nixpkgs/issues/394572
