From: "erdosxx" <erdosxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: viber: Cannot support fcitx5 input method
Date: Thu, 24 Apr 2025 10:18:34 +0000
Message-ID: <401388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401388
X-GitHub-Login: erdosxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After installing viber, I cannot change input method by fcitx5. 
It only supports English and cannot input Korean, Japanese and others.

I think that this issue is already reported as following.
https://unix.stackexchange.com/questions/384631/fcitx-doesnt-work-with-viber-in-arch-linux

If this is correct, we need to add fcitx5 plugin to viber plugin directory as above report.

Please check and support addition inputs. 

### Steps to reproduce

Install viber and fcitx5.
Setup fcitx5 to input Korean, Japanese and others.

After running viber, try to input message by changing input method.
We cannot change input methods and it only support English.

### Expected behaviour

After changing input methods in fcitx5, we can input message with Korean, Japanese and so on.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.24, NixOS, 25.05 (Warbler), 25.05.20250424.4975ac4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/m7fsmr2xrbhqjxxlk0nb23nc0mdsbf0b-source`
 
### Notify maintainers

@jagajaga 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401388
