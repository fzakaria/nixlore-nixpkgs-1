From: "Genei180" <Genei180@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sunshine: what(): No such node (root.devices) on Switch
Date: Fri, 28 Mar 2025 13:26:31 +0000
Message-ID: <394003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394003
X-GitHub-Login: Genei180
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

After Updating the System with nixos-rebuild switch, Sunshine no Longer comes up automatically.

After calling it via the Commandline it fails with:
```
[2025:03:28:13:43:18]: Info: Found AV1 encoder: av1_vaapi [vaapi]
terminate called after throwing an instance of 'boost::wrapexcept<boost::property_tree::ptree_bad_path>'
  what():  No such node (root.devices)
Aborted (core dumped)
```
### Steps to reproduce

Rebuilding the System with "nixos-rebuild switch" should be enough in my Understanding.

### Expected behaviour

I expected Sunshine to run Normally.

### Screenshots

_No response_

### Relevant log output
```console
[2025:03:28:13:43:18]: Info: Found AV1 encoder: av1_vaapi [vaapi]
terminate called after throwing an instance of 'boost::wrapexcept<boost::property_tree::ptree_bad_path>'
  what():  No such node (root.devices)
Aborted (core dumped)
```
### Additional context

Running sunshine via sudo, brings the webui up at least, but i couldn't connect too it from moonshine.

There exists a Discussion on the Sunshine Git Repo here: https://github.com/orgs/LizardByte/discussions/477
And a reddit discussion about the Same error on Arch here: https://www.reddit.com/r/archlinux/comments/1fxvs4e/does_anyone_use_sunshine_on_arch_linux/

With on Comment Mentioning that it has something todo with the Installed boost lib: https://www.reddit.com/r/archlinux/comments/1fxvs4e/comment/lqqf9sc/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button

A somehwat similar Issue exists:
https://github.com/NixOS/nixpkgs/issues/339865
With the same Problem, but it seems to differ, and have another source in my Understanding.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuña), 24.11.20240531.57610d2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5jgh89kgmrb687c254wxdac4cj5hqjw8-source`

### Notify maintainers

@devusb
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
GitHub: https://github.com/NixOS/nixpkgs/issues/394003
