From: "tinou98" <tinou98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-devedition: Dev edition now use the default profile
Date: Mon, 17 Mar 2025 08:03:25 +0000
Message-ID: <390600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390600
X-GitHub-Login: tinou98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

With the latest version, `firefox-devedition` defaults to the `default` profile, while it previously used the `dev-edition-default`.

### Steps to reproduce

- `nix run nixpkgs#firefox-devedition "about:profiles"` (137.0b2) shows a default profile of `default`
- `nix run nixpkgs/24.11#firefox-devedition "about:profiles"` (133.0b1) shows a default profile of `dev-edition-default`

### Expected behaviour

Both version should use the same profile

### Screenshots

![Image](https://github.com/user-attachments/assets/5ca9f29c-52f6-4583-8665-faaa65792c04)
Also worth noting, the new one partially present itself as dev edition (title bar and the title are missing developer, the logo is not right)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

I ran the test on a clean VM.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11pre674318.12228ff1752d`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Notify maintainers

@jopejoe1 @rhendric 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390600
