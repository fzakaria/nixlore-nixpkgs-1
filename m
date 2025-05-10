From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre-web: kobo support broken
Date: Sat, 10 May 2025 20:11:21 +0000
Message-ID: <405974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405974
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This "version bump" commit did more than bump the version, it broke the kobo feature. It seems there could be some way to get it back as it is marked as optional, but there is no changelog/release notes about this, so 🤷 

https://github.com/NixOS/nixpkgs/commit/7bdcfa1db80e063d68242037aacf753ef01df5a6

### Steps to reproduce

1. Install from master
2. Observe lack of kobo support


### Expected behaviour

Kobo support should work

### Screenshots

_No response_

### Relevant log output

If you enable debug mode, the logs will show:

```console
May 10 22:05:36 dewey calibre-web[406807]: [2025-05-10 22:05:36,792] DEBUG {cps.services:42} Cannot import SyncToken, syncing books with Kobo Devices will not work: No module named 'jsonschema'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/s8b6phy15mzjvx56vjdd1rdd8hr07qw5-source`
 

### Notify maintainers

@pborzenkov @getchoo @pyrox0  @ambroisie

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
GitHub: https://github.com/NixOS/nixpkgs/issues/405974
