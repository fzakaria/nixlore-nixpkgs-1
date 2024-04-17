From: "BCNelson" <BCNelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kde sound applet can't find devices
Date: Wed, 17 Apr 2024 21:50:23 +0000
Message-ID: <304905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304905
X-GitHub-Login: BCNelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The kde sound applet no longer has any controls in it 

### Steps To Reproduce
Steps to reproduce the behavior:
I'm not really sure but I updated to the latest unstable release 
1. update from `cfd6b5fc90b15709b780a5a1619695a88505a176` to `5672bc9dbf9d88246ddab5ac454e82318d094bb8`
i.e https://github.com/BCNelson/nix-config/commit/b20c768d086e3691101233ed24aef8b6b53023af

### Expected behavior
KDE applet has no detected devices

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/5659892/f7f9d507-ee09-483a-b221-956a27f99393)


### Additional context
Add any other context about the problem here.

### Notify maintainers

@K900 It looks like you made changes to pipewire and kde in the last few days #304310 and #304551 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
bcnelson@sierra-2 ~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(bcnelson): `""`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, unstable"`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304905
