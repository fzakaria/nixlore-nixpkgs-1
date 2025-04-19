From: "craigfurman" <craigfurman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-firmware: error on rtw89 wifi hardware
Date: Sat, 19 Apr 2025 12:48:11 +0000
Message-ID: <400067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400067
X-GitHub-Login: craigfurman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After updating from nixos-unstable revision 2631b0b7abcea6e640ce31cd78ea58910d31e650 to f675531bc7e6657c10a18b565cfebd8aa9e24c14 (which includes an upgrade of linux-firmware 20250311 to 20250410 in https://github.com/NixOS/nixpkgs/commit/5ed6b8e022f560b68f0d5503c42d48eb2f1469d7), wifi drivers do not appear to function, at least on my nixos machine.

I see "probe with driver rtw89_8852ce failed with error -22" in dmesg. Rebooting to an older nixos generation resolves the issue.

### Steps to reproduce

This is perhaps a weak bug report since I suspect the bug is coupled to particular hardware, and I do not possess a variety of wifi hardware to reproduce this more extensively. See above for package-versions that I suspect might be the proximate cause of this problem.

### Expected behaviour

wifi continues to function after updating linux-firmware

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.22, NixOS, 25.05 (Warbler), 25.05.20250409.f675531`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `""`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/400067
