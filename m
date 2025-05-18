From: "notjiatan" <notjiatan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merkuro: CalDav Not working in 25.05
Date: Sun, 18 May 2025 02:44:21 +0000
Message-ID: <408224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408224
X-GitHub-Login: notjiatan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

kdePackages.merkuro

When I try to add a new calendar in Merkuro, (settings > configure merkuro calendar > accounts > add account > DAV Groupware resource (webdav calendar), the popup to input your webdav credentials will temporarily popup for a few seconds, then it will immediately close the window; therefore the user is unable to add a webdav calendar  

### Steps to reproduce

^^
I have tested this using the latest 24.11 nixos iso, installing the plasma DE, switching the nix-channel to 25.05 then rebuilding & I can reproduce the same error

### Expected behaviour

The credential window should stay open & allow me to add a webdav calendar 

### Screenshots

![Image](https://github.com/user-attachments/assets/5ae5e0b3-3f53-4aa3-9b35-2e84b3920f62)

![Image](https://github.com/user-attachments/assets/35130897-a38c-44d9-a4d6-09dddf95ebe1)

### Relevant log output

```console
Nothing appears in the command line when running the executable "merkuro-calendar" and reproducing the bug
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.28, NixOS, 25.05 (Warbler), 25.05beta801537.2e1496bf8652`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, nixos-unstable-24.11, plasma-manager"`
 - nixpkgs: `/nix/store/vvpi1cqrksxm6d4kpwmlnfw17r3sxxc1-nixos-25.05/nixos`

### Notify maintainers

@ilya-fedin @K900 @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel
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
GitHub: https://github.com/NixOS/nixpkgs/issues/408224
