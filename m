From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimevr: Application launches blank
Date: Thu, 08 May 2025 12:06:00 +0000
Message-ID: <405212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405212
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Launching slimevr from the .desktop file causes the server and app to launch, then the app to immediately crash.

Launching slimevr from the terminal causes the server and application to launch and the application to stay open but be completely blank and unusable.

### Steps to reproduce

1. Install slimevr from unstable
2. launch

### Expected behaviour

The application should launch and allow the user to configure it.

### Screenshots

![SlimeVR launched from the terminal](https://github.com/user-attachments/assets/92a45085-76cd-4d0e-accd-111ab1d4577a)

### Relevant log output

```console
INFO [slimevr] Server found on path: /nix/store/ndjsn564da3fqj2r5b5vh290gg0w0m23-slimevr-server-0.14.1/share/slimevr
INFO [slimevr] Using Java binary: "/nix/store/ilr3fvk78n0wv4c1s2n39m7bicrj7m0k-openjdk-17.0.14+7/lib/openjdk/bin/java"
Gtk-Message: 22:04:27.338: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init
INFO [slimevr::presence, discord_presence] connected to Discord!
Failed to create GBM buffer of size 1289x709: Invalid argument
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-zen1, NixOS, 25.05 (Warbler), 25.05.20250501.f02fddb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/zggank8h7rfa8p2rrnwymjcpj3k4ds5l-source`

### Notify maintainers

@gale-username 
@ImUrX 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405212
