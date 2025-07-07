From: "CyberReaper00" <CyberReaper00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/chromium: Out of Date Documentation
Date: Mon, 07 Jul 2025 07:14:23 +0000
Message-ID: <423124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423124
X-GitHub-Login: CyberReaper00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the problem

I was going through **_man configuration.nix_** and i found this setting for chromium and so i tried to change them as it just seemed like a good idea and in the manual there were many links that were provided as reference for further configuration details

but instead the links provided were either incorrect and did not work or the subsequent sites did not provide enough information to be useful

i have provided below the links that should be removed for the appropriate config and the links that should be used to replace them

## Proposed solution

### programs.chromium.extensions

provided

       1. https://chrome.google.com/webstore/category/extensions
       2. https://cloud.google.com/docs/chrome-enterprise/policies/?policy=ExtensionInstallForcelist

replacement

       1. https://chromewebstore.google.com/category/extensions
       2. https://chromeenterprise.google/policies/?policy=ExtensionInstallForcelist

### programs.chromium.extraOpts

provided

       1. https://cloud.google.com/docs/chrome-enterprise/policies/

replacement

       1. https://chromeenterprise.google/policies/

### programs.chromium.initialPrefs

provided

       1. https://www.chromium.org/administrators/configuring-other-preferences/

replacement

       1. https://serverfault.com/questions/635202/how-can-i-customize-the-default-settings-when-deploying-google-chrome-for-busine/635203#635203
       2. https://chromium.googlesource.com/chromium/src/+/32352ad08ee673a4d43e8593ce988b224f6482d3/chrome/common/pref_names.cc
       3. https://chromium.googlesource.com/chromium/src/+/32352ad08ee673a4d43e8593ce988b224f6482d3/chrome/common/pref_names.h

_the current link for the above config worked but didnt provide a comprehensive text of the configuration, the replacement urls provide subsequently further details respectively and the user may choose to use the appropriate reference out of the above for the depth of settings they wish to change_
- --
### Notify maintainers

@networkException
@emilylange

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423124
