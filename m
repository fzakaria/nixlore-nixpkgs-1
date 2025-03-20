From: "coubi64" <coubi64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bambu-studio: failed to install network library
Date: Thu, 20 Mar 2025 18:05:25 +0000
Message-ID: <391622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391622
X-GitHub-Login: coubi64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

With the latest bambu-studio package update, a library installation makes bambu-studio crash.

In terminal, i have this error:

> [frederic@pc-bureau:~]$ bambu-studio 
[2025-03-20 18:58:48.774618] [0x00007f13875fd940] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
loading network module at /home/frederic/.config/BambuStudio/plugins/libbambu_networking.so
after dlopen, network_module is 0x2f9ffa40
free(): invalid pointer
Aborted (core dumped)




### Steps to reproduce

1) Launch Bambu Studio
2) It tries to update and stop at 50%
3) Then it crashes and shuts down

### Expected behaviour

update should succeed and application stay opened

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[frederic@pc-bureau:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 24.11 (Vicuna), 24.11.715880.b75693fb46bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/391622
