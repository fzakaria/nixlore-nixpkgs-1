From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epsonscan2: Can't connect to network printer
Date: Sun, 27 Apr 2025 12:48:47 +0000
Message-ID: <402273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402273
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have an Epson ET-2865 and I can't use epsonscan2 over the network. However, it works fine over USB. In contrast, the [Flatpak on Flathub](https://flathub.org/apps/net.epson.epsonscan2) does work fine over the network.

### Steps to reproduce

1. Open Epson Scan 2
2. Wait for autodetecting printer
3. Select printer and click Next (See Figure 1)
4. Observe error (See Figure 2)

Figure 1:
![Epson Scan 2 printer selection showing the option to connect to an Epson ET-2860 Series printer at 10.0.0.149](https://scrumplex.rocks/img/1745757823_Oocha1.png)

Figure 2:
![Epson Scan 2 error dialog showing the message "Unable to communicate with the scanner. Make sure the scanner is connected to the computer and turned on."](https://scrumplex.rocks/img/1745757827_eiw8Ah.png)

### Expected behaviour

The application opens the main window

### Screenshots

_No response_

### Relevant log output

```console
There is no log output, except two occurrences of `libpng warning: iCCP: known incorrect sRGB profile`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`

### Notify maintainers

@james-atkins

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
GitHub: https://github.com/NixOS/nixpkgs/issues/402273
