From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pritunl-client: systemd service and client desktop don't exist.
Date: Thu, 05 Jun 2025 09:00:33 +0000
Message-ID: <414178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414178
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Good morning,

Some versions previously did not include the Pritunl service in Nix settings.
You should launch from the terminal `sudo pritunl-client-service` to start the daemon process in foreground and launch the client from the terminal too. `pritunl-client-electron`.

In official repos, you have the .desktop file to start launch from any DE or WM https://github.com/pritunl/pritunl-client-electron/tree/master/resources_linux

Same for systemd daemon https://github.com/pritunl/pritunl/tree/master/data/systemd

Could you add this to the package and Nix settings to fully integrate Pritunl with NixOS?

### Steps to reproduce

You cannot start the daemon from any, you must init from cli
You cannot start the client from any desktop or wm (.desktop) you must init from cli

### Expected behaviour

Runs 100%

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.9, NixOS, 25.05 (Warbler), 25.05.20250602.10d7f8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/malv0jrc9p3nm4rqjqg1y3v7h3bck176-source`
```

### Notify maintainers

@minizilla @andrevmatos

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414178
