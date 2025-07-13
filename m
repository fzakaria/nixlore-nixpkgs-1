From: "KShivum" <KShivum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenLinkHub: Unable to run as service or in general
Date: Sun, 13 Jul 2025 03:23:49 +0000
Message-ID: <424725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424725
X-GitHub-Login: KShivum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Hi, I am unable to actually get OpenLinkHub running. Running it gives an error "panic: open /home/user/database/rgb.json: no such file or directory" Which a comment on on the AUR page for it says it is due to it not running as a service. But no service was created

### Steps to reproduce

Install OpenLinkHub in nixpkgs
Run OpenLinkHub
Error 
```
panic: open /home/{user}/database/rgb.json: no such file or directory

goroutine 1 [running]:
OpenLinkHub/src/rgb.Init()
	OpenLinkHub/src/rgb/rgb.go:92 +0x158
OpenLinkHub/src/controller.Start()
	OpenLinkHub/src/controller/controller.go:32 +0xf7
main.main()
	OpenLinkHub/main.go:26 +0x1f
```

Run sudo systemctl start OpenLinkHub
Error: 
```
Failed to start OpenLinkHub.service: Unit OpenLinkHub.service not found.
```


### Expected behaviour

OpenLinkHub to run successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.4, NixOS, 25.11 (Xantusia), 25.11.20250704.5c724ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nix-ld, nixos"`
 - nixpkgs: `/nix/store/cd7fkv2r1nflz758r8bsnqfvkq7f72wj-source`

### Notify maintainers

@Bot-wxt1221 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424725
