From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cross-seed: should `settings` default to values from `cross-seed gen-config`
Date: Sun, 13 Apr 2025 08:53:51 +0000
Message-ID: <398305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398305
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

More of a discussion than an actual bug report: I was bitten a few times from `settings` being empty rather than e.g: defaulting to the values from `cross-seed gen-config` (see cross-seed/cross-seed#951).

This is especially pertinent for the various timing/search options which are documented as being finely tuned for performance without hammering trackers. I ended up having to run `cross-seed gen-config` and copy-pasting those values straight into my configuration.

Should the module be modified to use `cross-seed gen-config` for its default settings (then user settings, then secret settings)?

### Steps to reproduce

Setup the module without any of the search/timing options, observe that `cross-seed` is not doing anything.

Add search/timing options, observe that `cross-seed` has started searching for torrents to link and cross-seed.

### Expected behaviour

It Just Works :tm:

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.62, NixOS, 25.05 (Warbler), 25.05.20250409.ef3a956`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/d3zlixrjdffnpc2g6sjgmsdkj8r5cn0c-source`

### Notify maintainers

@pta2002 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398305
