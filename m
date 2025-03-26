From: "WillsterJohnson" <WillsterJohnson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: browser dock option missing
Date: Wed, 26 Mar 2025 03:39:00 +0000
Message-ID: <393285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393285
X-GitHub-Login: WillsterJohnson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Under the 'docks' option in the toolbar, there should be the option to add a custom browser dock. This option is missing.

### Steps to reproduce

1. Install `obs-studio`
2. Launch OBS Studio
3. Click the 'Docks' menu in the toolbar
4. Observe that there is no option to add a browser dock

### Expected behaviour

There should be the option to add a browser dock

### Screenshots

Image taken of OBS on NixOS;

![Image](https://github.com/user-attachments/assets/3729f66d-4033-47e0-8b96-8067924733a8)

Image taken of OBS on Windows (via YouTube video, uploaded ~1 year ago);

![Image](https://github.com/user-attachments/assets/4094ed7a-7cf9-4703-9be5-30a16fdf26b0)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241026.86e78d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/y8pbnccb8bc1p8fchx7zkb0874yblrg3-source`


### Notify maintainers

@jb55 @materusPL @fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393285
