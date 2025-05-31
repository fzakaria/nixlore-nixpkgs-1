From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.plugins: Why was pycharm-community removed from all the plugins in plugins.json?
Date: Sat, 31 May 2025 16:28:46 +0000
Message-ID: <412715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412715
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Hey nix people, this is my first bug submission, so I hope I got everything correct, otherwise please educate me 😇

Now for the bug.
For some reason, pycharm-community was removed from all the plugins as a compatible IDE in the commit https://github.com/NixOS/nixpkgs/blob/605b30f7cd7517f007ad08951e53ce0db7aa8ff7/pkgs/applications/editors/jetbrains/plugins/plugins.json ?

### Steps to reproduce

Just try
```nix
pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.pycharm-community ["nixidea"]
```
and you will get the error
```text
error: Plugin with id 8607 does not support IDE pycharm-community
```

### Expected behaviour

It was suppose to build, I think pycharm-community was removed by mistake

### Screenshots

_No response_

### Relevant log output

```console
error: Plugin with id 8607 does not support IDE pycharm-community
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.2-asahi, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`


### Notify maintainers

Hey @jamesward, can you help out here since you made the commit?

CC: @edwtjo @leona-ya @theCapypara @thiagokokada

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412715
