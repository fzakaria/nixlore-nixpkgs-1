From: "jess-sch" <jess-sch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: simple-scan: missing icons
Date: Sun, 09 Feb 2025 22:53:55 +0000
Message-ID: <380751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380751
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Within simple-scan on a NixOS 24.11 GNOME setup, various icons are replaced by placeholders. This affects:
* The scan icon in 'All Pages from Feeder' and 'Multiple Pages from Flatbed' mode
* the pictograms in 'Reorder Pages'
* The button 'Crop the selected page'

### Steps to reproduce

* Install NixOS 24.11 with the GNOME iso
* Open simple-scan
* Look at the scan button (after switching to the correct mode)
* Open the Hamburger Menu and select 'Reorder Pages'
* Start a scan

### Expected behaviour

The icons are correctly displayed

### Screenshots

![Image](https://github.com/user-attachments/assets/bb0de420-527e-4d85-bacd-a717b741f03e)

![Image](https://github.com/user-attachments/assets/e7468905-cc0a-4245-992c-d0aebe4f9334)

### Relevant log output

```console

```

### Additional context

When running the same application as a flatpak from flathub, it works fine.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.75, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `not found`


### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 j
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380751
