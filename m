From: "Joseph-DiGiovanni" <Joseph-DiGiovanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf: Always store cookies/data toggle missing
Date: Thu, 06 Mar 2025 06:17:53 +0000
Message-ID: <387506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387506
X-GitHub-Login: Joseph-DiGiovanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

The option to add exceptions to deleting cookies/data on close is not present in the site information menu. This applies to both `librewolf` and `librewolf-unwrapped` packages.

### Steps to reproduce

1. Open LibreWolf
2. Navigate to any website
3. Click the lock icon next to the URL
4. The "Always store cookies/data" option is not there

### Expected behaviour

Always store cookies/data option should be present in the site information menu.

### Screenshots

![Image](https://github.com/user-attachments/assets/8b9a6b68-5dcf-4fcb-a703-8c0470dbdbc7)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 24.11 (Vicuna), 24.11.20250228.b27ba4e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5k90vvmnhiyjfyz2fq2qcznb2l13c8x8-source`

### Notify maintainers

@squalus @dwrege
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387506
