From: "hosmir" <hosmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vmware-horizon-client "The connection to the remote computer failed"
Date: Sat, 21 Dec 2024 10:15:43 +0000
Message-ID: <367060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367060
X-GitHub-Login: hosmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When attempting to connect to a remote desktop, I get "The connection to the remote computer failed" error. The login to the server works, but the desktop can not be launched.

## Steps To Reproduce

Steps to reproduce the behavior:

1. start vmware-view
2. login to vdi
3. launch a desktop
4. "The connection to the remote computer failed"

## Expected behavior

Used to launch previously. I have not made any big changes to the system since the last time it worked.

## Screenshots

![image](https://github.com/user-attachments/assets/54cc08a5-b712-434a-a7f2-6f40898c5411)

## Additional context

`vmware-remotemks: error while loading shared libraries: libpng16.so.16: cannot open shared object file: No such file or directory`
For which I installed `libpng`, but the issue remians.

Log file content below.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`
## Notify maintainers

@buckley310

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

EDIT: typo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367060
