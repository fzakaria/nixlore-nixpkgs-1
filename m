From: "jaworek" <jaworek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arc-browser: package is not codesigned
Date: Sun, 06 Apr 2025 18:28:27 +0000
Message-ID: <396620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396620
X-GitHub-Login: jaworek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Hey, I recently switched to `arc-browser` installation from homebrew to package from nixpkgs. I'm using Enpass password manager extension and I'm getting an error that browser is not codesigned.

https://github.com/user-attachments/assets/2c16d838-b75c-4438-ac95-6ed3dc9d65e8

### Steps to reproduce

1. Install `arc-browser` from nixpkgs
2. Install Enpass from Chrome Web Store: https://chromewebstore.google.com/detail/enpass-password-manager/kmcfomidfpdkfieipokbalgegidffkal
3. Install Enpass desktop application: https://www.enpass.io/downloads/
4. Open Enpass extension in Arc Browser
5. Get an error about it not being codesigned

### Expected behaviour

Extension works correctly with Enpass desktop

### Screenshots

_No response_

### Relevant log output
```console
browser
code : 3
origin : chrome-extension://kmcfomidfpdkfieipokbalgegidffkal
path : /nix/store/cgkwnkyipjmk3fkqx886b9gjqzxb99rg-arc-browser-1.83.0-59042/Applications/Arc.app/Contents/Frameworks/ArcCore.framework/Versions/A/Helpers/Browser Helper.app/Contents/MacOS/Browser Helper
port : 55380
server_port : 10391
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `""`
 - nixpkgs: `/nix/store/nj969491bgajjwfdyargv81bbay81nw6-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@DontEatOreo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396620
