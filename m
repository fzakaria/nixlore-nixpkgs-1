From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: softmaker-office-nx (and maybe softmaker-office): enableing german spell checking and it's duden feature freezes textmaker
Date: Mon, 05 May 2025 13:26:15 +0000
Message-ID: <404372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404372
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Softmakeroffice textmaker freezes as soon I try to input text into it. That problem appeared after enabling the german spell checker with the duden spell check feature.

![Image](https://github.com/user-attachments/assets/2732af9c-f6a3-4d7f-80fe-b2511fd837dd)

Enabling the german spellchecker without the duden features doesn't trigger the problem.

There is no commandline output after softmakeroffice freezes. There also seems to be no log in the ~SoftMaker folder in which it saves it's config files. That's why I don't know how to track the issue down a bit.
But I am sure it wont be a problem to reproduce the issue since it's the same on both of my machines.

### Steps to reproduce

1. open textmakernx
2. open it's settings dialog
3. go to the 4th tab named language
4. set spell checkers language to german/deutsch
5. make sure the duden option is enabled (the 3rd checkbox)
6. input text in the document and see textmaker freezing

### Expected behaviour

The german duden spellchecker should work and not crash textmaker

### Additional context

I've tried to reproduce the issue with the official fedora package in a distrobox. There the german dude spellchecking worked. The problem seems to be related to the nix package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4-cachyos, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
There are no maintainers inside the build file. I've notified the last persons who worked on that package.
@liberodark @GaetanLepage

I think that is the last problem that I've recognized with that package for now :)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404372
