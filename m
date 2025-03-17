From: "soulwhisper" <soulwhisper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Forgejo: locales are missing from the source tree
Date: Mon, 17 Mar 2025 07:33:36 +0000
Message-ID: <390590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390590
X-GitHub-Login: soulwhisper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

forgejo v10.0.1 failed to start, report

 `01 ...rvices/cron/tasks.go:210:RegisterTaskFatal() [F] Unable to register cron task update_mirrors Error: translation is missing for task "update_mirrors", please add translation for "admin.dashboard.update_mirrors"`

related solution method could be [link](https://archive.is/Wz97e).

### Steps to reproduce

fresh install

### Expected behaviour

service init should have no errors and be functional.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.6.76, NixOS, 24.11 (Vicuna), 24.11.20250316.a1185f4`
- multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/l75sdw6vydkwaa6cfrf33h2pnzikpxm8-source`


### Notify maintainers

@emilylange @urandom2 @bendlas @adamcstephens @NyCodeGHG @pyrox0 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390590
