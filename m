From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gns3-server: can't add VMWare Templates
Date: Fri, 20 Sep 2024 14:14:27 +0000
Message-ID: <343278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343278
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Adding an VMWare Template to GNS3 is not possible due to VMWare Workstation not being found in the Path.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Open Preferences
2. Go to VMWare VMs
3. Click on New
4. Get error

### Expected behavior

It should be able to find my VMWare VMs and select them.

### Screenshots

![image](https://github.com/user-attachments/assets/0bbd5091-f08f-495c-8848-fa1f471f9f16)

### Additional context

None

### Notify maintainers

@anthonyroussel 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos-24.05"`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343278
