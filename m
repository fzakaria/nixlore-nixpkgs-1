From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fritzing: simulation fails with `Error loading ngspice shared library`
Date: Mon, 06 Jan 2025 21:05:39 +0000
Message-ID: <371554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371554
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Fritzing simulation does not run.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install and run Fritzing using nixpkgs with `Fritzing --debug` so you can see the logs
2. Create an schematic
3. Click the simulate button

## Expected behavior

Simulation runs.

## Screenshots

![image](https://github.com/user-attachments/assets/d20607a2-164a-44fb-aafa-4a7978644ed4)

## Additional context

I tried installing `ngspice` through nixpkgs, it available in the PATH.

See log tail:

```
"Searching for ngspice in the following directories:"
"  /nix/store/hfq99gcidwf5z99m2j3k6ln7bagn2prc-qtwayland-6.8.1/lib/qt-6/plugins"
"  /nix/store/aqzkiaszqzsnk8v09jiqimwp09jfjm70-qtsvg-6.8.1/lib/qt-6/plugins"
"  /nix/store/dh5kclrfrvk7aknvk22n2bnz4x8kj1q6-qtbase-6.8.1/lib/qt-6/plugins"
"  /nix/store/jkxqglm54v5vyl3xcqbaidv1q3nxxki7-qttools-6.8.1/lib/qt-6/plugins"
"  /nix/store/kfacgz2mdq6dfzpyiih9qq9x8n6cmail-qtdeclarative-6.8.1/lib/qt-6/plugins"
"  /home/giggio/.local/lib/qt-6/plugins"
"  /home/giggio/.nix-profile/lib/qt-6/plugins"
"  /nix/var/nix/profiles/default/lib/qt-6/plugins"
"  /nix/store/sd4fvqvmgvvmmrk5q1l8lcsmzcfiqs2c-kitty-0.37.0/lib/qt-6/plugins"
"  /nix/store/n0kgp5as3s85fm58nahp56zssj33pkxz-imagemagick-7.1.1-40/lib/qt-6/plugins"
"  /nix/store/iiyi3qckyv3afbyn8wmrbj3y8faf6dl3-ncurses-6.4.20221231-dev/lib/qt-6/plugins"
"  /home/giggio/.local/lib/qt-6/plugins"
"  /home/giggio/.nix-profile/lib/qt-6/plugins"
"  /nix/var/nix/profiles/default/lib/qt-6/plugins"
"  /usr/local/lib/qt-6/plugins"
"  /usr/local/lib/qt-6/plugins"
"  /usr/lib/qt-6/plugins"
"  /usr/lib/qt-6/plugins"
"  /lib/qt-6/plugins"
"  /lib/qt-6/plugins"
"  /usr/lib/qt-6/plugins"
"  /usr/local/lib/qt-6/plugins"
"  /snap/lib/qt-6/plugins"
"  /snap/lib/qt-6/plugins"
"  /home/giggio/.local/lib/qt-6/plugins"
"  /home/giggio/.local/share/npm/lib/qt-6/plugins"
"  /home/giggio/.krew/lib/qt-6/plugins"
"  /nix/store/mwg1sls8a4s55c91vvi2s2cvdl1qpb07-fritzing-1.0.4/bin"
"Error loading ngspice shared library: Unknown error"
```

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-51-generic, Ubuntu, 24.04.1 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/giggio/.nix-defexpr/channels/nixpkgs`

## Notify maintainers

@robberer
@muscaln

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371554
