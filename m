From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sssd` doesn't renew the keytab file
Date: Tue, 21 Nov 2023 10:23:13 +0000
Message-ID: <268924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268924
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sssd never renews the keytab file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `sssd` with an AD backend.

### Expected behavior
The keytab is refreshed from time to time

### Additional context
Sssd uses the `adcli` tool for the keytab renewal. https://github.com/SSSD/sssd/blob/098bf64a03e5e7c054bd0e40717484d45c93d031/src/providers/ad/ad_machine_pw_renewal.c#L39 details the usage.

### Notify maintainers

@illustris 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.0, NixOS, 23.05 (Stoat), 23.05.20231116.9fb1225`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
find: Failed to restore initial working directory: /home/zaes_wa: Permission denied
 - channels(root): `""`
 - channels(zaes_wa): `"nixpkgs-21.11.334247.573095944e7"`

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268924
