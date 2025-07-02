From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: peazip: Gnome can't find the package's icon and name
Date: Wed, 02 Jul 2025 18:37:06 +0000
Message-ID: <421876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421876
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Whenever I open peazip from the Gnome Shell, terminal or just open a file in peazip, then perform Alt+Tab I notice that the name and icon of peazip are missing from the Alt+Tab application selector.

I tried to fiddle with the package definition but was unable to get it to display name and icon.
Maybe the package maintainer knows a bit more about the package. @auroraanna 

### Steps to reproduce

1. open peazip within Gnome DE
2. perform "Alt+Tab"
3. notice the peazip entry in the Alt+Tab menu

### Expected behaviour

The peazip should have name and icon in the Alt+Tab menu in Gnome

### Screenshots

Note that the first application in the following screenshot is peazip and its name and icon are missing.
![Image](https://github.com/user-attachments/assets/f1f7606f-55d7-4353-8031-47fd295986c0)

### Relevant log output
This is the output of running peazip from a console. The EAccessViolation part occurs after I close the peazip window.
```console
peazip
setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance
beginResetModel called; about to emit modelAboutToBeReset
endResetModel called; about to emit modelReset
beginResetModel called; about to emit modelAboutToBeReset
endResetModel called; about to emit modelReset
beginResetModel called; about to emit modelAboutToBeReset
endResetModel called; about to emit modelReset
beginResetModel called; about to emit modelAboutToBeReset
endResetModel called; about to emit modelReset
An unhandled exception occurred at $00007F1D02B9BC86:
EAccessViolation: 
  $00007F1D02B9BC86
  $00007F1D0361D712
  $00007F1D0325CA71
  $00007F1D0326D9B2
  $00007F1D03E1FD85
  $00007F1D03DEA1B7
  $00007F1D03DFF008
  $00007F1D03E071C0
  $00007F1D03F75805
  $00007F1D02A119D6
  $00007F1D03DA19FD
  $00007F1D029B4408
  $00007F1D029B8258
  $00007F1D02B8D594
  $00007F1D02B8D85E
  $00007F1D04644271
  $00007F1D0464433E

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.11 (Xantusia), 25.11.20250701.d31a91c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/d6npj0y2505nyclxa19v04hvvkdmkmkj-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421876
