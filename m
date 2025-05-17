From: "makuru-org" <makuru-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trunk: missing dart for SCSS.
Date: Sat, 17 May 2025 17:07:23 +0000
Message-ID: <408053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408053
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Fails to run SCSS imports, due to missing perl dependency.

### Steps to reproduce

add import a SCSS file to your index.html
run `trunk serve`
see it pulls perl

### Expected behaviour

trunk doesnt error out.

### Screenshots

_No response_

### Relevant log output

```console
trunk serve -c      
2025-05-17T16:55:52.157685Z  INFO 🚀 Starting trunk 0.21.13
2025-05-17T16:55:52.158514Z  INFO ⏫ Found an update of trunk: 0.21.13 -> 0.21.14
2025-05-17T16:55:52.367997Z  INFO 📦 starting build
2025-05-17T16:55:52.582672Z  INFO downloading sass version="1.69.5"
    Finished `dev` profile [unoptimized + debuginfo] target(s) in 0.15s
2025-05-17T16:55:54.129068Z  INFO installing sass
2025-05-17T16:55:54.236280Z  INFO downloading wasm-bindgen version="0.2.100"
Could not start dynamically linked executable: /home/thinkpad/.cache/trunk/sass-1.69.5/src/dart
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
2025-05-17T16:55:55.875085Z  INFO installing wasm-bindgen
^C
```

### Additional context

I could fix the error by `steam-run trunk serve`


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.05 (Warbler), 25.05.20250510.d89fc19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/ccfwxygjrarahgfv5865x2f828sjr5h0-source`

### Notify maintainers


@freezeboy @ctron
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
GitHub: https://github.com/NixOS/nixpkgs/issues/408053
