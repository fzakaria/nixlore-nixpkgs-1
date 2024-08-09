From: "AtaraxiaSjel" <AtaraxiaSjel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocserv: "error in crypt()" in ocpasswd
Date: Fri, 09 Aug 2024 11:51:03 +0000
Message-ID: <333428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333428
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to create a .passwd file using the `ocpasswd` utility from the `ocserv` package (OpenConnect VPN Server), I encounter the following error:
```bash
> ocpasswd -c sample.passwd example
Enter password: 
Re-enter password: 
Error in crypt().
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix shell nixpkgs#ocserv
2. ocpasswd -c sample.passwd example

### Expected behavior
The ocpasswd utility should create the .passwd file without throwing any errors when provided with valid input.

### Notify maintainers

@NeverBehave 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3-lqx1, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/etc/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333428
