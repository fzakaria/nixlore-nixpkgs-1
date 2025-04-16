From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.goland: full line inference not working
Date: Wed, 16 Apr 2025 21:07:15 +0000
Message-ID: <399315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399315
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Full line inference does not work in GoLand (and most likely other JetBrains IDEs), reporting the following error in Settings -> Editor -> General -> Inline Completion:
> As your device is currently not supported or there are issues with Full Line execution, you may not see suggestions. Please contact customer support.

### Steps to reproduce

Install GoLand and try to use local full line completion.

### Expected behaviour

Full line completion should work.

### Screenshots

_No response_

### Relevant log output

```console
2025-04-16 21:59:36,324 [ 310721]   WARN - #o.j.c.f.l.p.d.a.n.NativeServerDiagnostic$Companion - Could not start dynamically linked executable: /home/jf-uu/.cache/JetBrains/GoLand2024.3/full-line/models/e7758043-19ff-38c7-87a7-d4948f3be345/full-line-inference.zip_extracted/full-line-inference
2025-04-16 21:59:36,324 [ 310721]   WARN - #o.j.c.f.l.p.d.a.n.NativeServerDiagnostic$Companion - NixOS cannot run dynamically linked executables intended for generic
2025-04-16 21:59:36,324 [ 310721]   WARN - #o.j.c.f.l.p.d.a.n.NativeServerDiagnostic$Companion - linux environments out of the box. For more information, see:
2025-04-16 21:59:36,324 [ 310721]   WARN - #o.j.c.f.l.p.d.a.n.NativeServerDiagnostic$Companion - https://nix.dev/permalink/stub-ld
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250402.b7ba7f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/nj969491bgajjwfdyargv81bbay81nw6-source`

### Notify maintainers

@tymscar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399315
