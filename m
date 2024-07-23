From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KMail: missing dependencies
Date: Tue, 23 Jul 2024 14:42:56 +0000
Message-ID: <329423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329423
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `kmail` from `kdepackages`. When I launched the email client at first, it crashed because `kmail-account-wizard` wasn't installed. After installing that, it would still crash with an error of `Unable to obtain agent type ''`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add kmail to system packages
2. kmail doesn't work out of the box
3. kmail will still crash when adding `kmail-account-wizard`

### Expected behavior
I expect all necessary dependencies of kmail to be installed with the package.

### Screenshots
![image](https://github.com/user-attachments/assets/d7144444-53db-471e-8935-c320128ff112)

### Additional context
- I'm a new-ish user of nix
- KDE Plasma 6 Wayland
- Relevant depends
```nix
      kdepim-addons
      kmail
      kmailtransport
      kmail-account-wizard
      ktexttemplate
```

### Notify maintainers
@K900 @ilya-fedin @LunNova @mjm @NickCao @SuperSandro2000 @ttuegel 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.05 (Uakari), 24.05.3164.63d37ccd2d17`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixgl, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/329423
