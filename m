From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pleroma installation fails
Date: Thu, 14 Dec 2023 17:46:20 +0000
Message-ID: <274267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274267
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to set up Pleroma. I'm following the instructions on NixOS manual: https://nixos.org/manual/nixos/stable/#module-services-pleroma-generate-config

However, generating the Pleroma config fails.

### Steps To Reproduce

Steps to reproduce the behavior:
```
$ nix-shell -p pleroma --run "pleroma_ctl instance gen --output config.exs"
cat: /nix/store/5x3vrwqmg0xsh7hs30k3hqy153dv6vlv-pleroma-2.6.0/releases/COOKIE: No such file or directory`
```

### Expected behavior

Config files should've been generated.

### Notify maintainers

@picnoir @yu-re-ka @Kloenk @yayayayaka 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.git.a54ab23b588a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpkgs
````

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274267
