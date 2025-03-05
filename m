From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: quartus-prime-lite: not using system theme
Date: Wed, 05 Mar 2025 20:31:41 +0000
Message-ID: <387393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387393
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I believe quartus should be using the system theme. I have qt/gtk theme setup on my machine, every other app use the theme they should but it would appear that quartus does not.
 

### Steps to reproduce

Try setting up a qt theme
Test a qt app see the theme applied
Test quartus see the theme is not applied

### Expected behaviour

It should use system theme, dark in the follwing screenshot

### Screenshots

![Image](https://github.com/user-attachments/assets/016fbfd8-8e71-4c1f-a762-1ab3fed7912d)

### Relevant log output

```console

```

### Additional context

I've seen some posts mentionning that quartus follows system theme on linux that's why i'm reporting this here. I'm using wayland and hyprland. I believe hyprland is not responsible for this (as other apps using qt use system theme), however i could not find an other xwayland app on my machine to test, but it could be because quartus uses xwayland.

### System metadata

```
~: nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250227.6313551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mipgp0fr3zlcihi4x7xb67v47yfxwcwh-source`
```

### Notify maintainers

@bjornfor 
@kwohlfahrt 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387393
