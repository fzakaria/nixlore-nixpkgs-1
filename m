From: "harmadasg" <harmadasg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.idea-community-bin: IntelliJ Bundled Markdown Plugin Broken
Date: Thu, 24 Apr 2025 19:42:53 +0000
Message-ID: <401540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401540
X-GitHub-Login: harmadasg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

It is pretty much the same as https://github.com/NixOS/nixpkgs/issues/247148

Suspicious log entry:
 ```
2025-04-24 20:35:40,441 [  24612]   WARN - #c.i.u.j.JBCefApp - JCEF: minimum supported API version is 1.18, current is 1.16 (Use JBR bundled with the IDE) 
```

### Steps to reproduce

1. Open IntelliJ IDEA's settings (`ctrl+alt+s`)
2. On left-hand menu, go to Languages & Frameworks -> Markdown
3. Top of the Markdown settings area says "There are no available preview providers"

### Expected behaviour

Bundled Markdown plugin should work.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

~ $ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`

### Notify maintainers

@edwtjo @gytis-ivaskevicius @steinybot @AnatolyPopov

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401540
