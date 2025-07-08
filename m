From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uhk-agent: fails to launch with NIXOS_OZONE_WL (wayland arguments)
Date: Tue, 08 Jul 2025 22:03:13 +0000
Message-ID: <423634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423634
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

uhk-agent doesn't recognize wayland arguments and fails to launch

```
uhk-agent
17:56:22.473 › [Electron Main] command line arguments {
  _unknown: [
    '--ozone-platform-hint=auto',
    '--enable-features=WaylandWindowDecorations',
    '--enable-wayland-ime=true'
  ]
}
17:56:22.476 › [Electron Main] init services.
17:56:22.476 › [Electron Main] packagesDir: /nix/store/qab8nh03rms5pp7drdzvq4nkbqh5nm97-uhk-agent-7.0.1/opt/uhk-agent
```

Relevant issue https://github.com/NixOS/nixpkgs/issues/296939

Since this package is Open Source we should have no problem building from source I believe. 



### Steps to reproduce

1: Use a Wayland enabled system
2: `nix run nixpkgs#uhk-agent`

### Expected behaviour

The program launches sucessfully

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
 - host os: `Linux 6.15.4-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250630.3016b4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`
```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@ngiger 
@NickCao 
@TomaSajt 


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423634
