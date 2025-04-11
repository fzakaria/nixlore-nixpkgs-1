From: "hiracat" <hiracat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: fails to launch after loading network module
Date: Fri, 11 Apr 2025 21:35:24 +0000
Message-ID: <398019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398019
X-GitHub-Login: hiracat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I had the network plugin installed previously, and I upgraded all my packages. When I launched bambu studio it attempted to install the network plugin, and says it successfully istalled it, but the terminal output was this
```
loading network module at /home/forest/.config/BambuStudio/plugins/libbambu_networking.so
after dlopen, network_module is 0x148e97a0
free(): invalid pointer
zsh: IOT instruction (core dumped)  bambu-studio
```
any subsequent launches are met with just this
```
[2025-04-11 17:30:14.371468] [0x00007f5212723900] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
loading network module at /home/forest/.config/BambuStudio/plugins/libbambu_networking.so
after dlopen, network_module is 0x1d5980e0
free(): invalid pointer
zsh: IOT instruction (core dumped)  bambu-studi
```

### Steps to reproduce

install bambu studio from nixpkgs unstable from around 2 weeks ago, install network plugin, upgrade

### Expected behaviour

It should have launched

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/zd0x43g1jcav0xy0k6q9pdhy3bvif77n-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/398019
