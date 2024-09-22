From: "RadiantZen" <RadiantZen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stirling PDF Module missing dependencies
Date: Sun, 22 Sep 2024 12:41:04 +0000
Message-ID: <343715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343715
X-GitHub-Login: RadiantZen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Stirling PDF module is missing the Ghostscript (gs) dependency for compression, resulting in an error when trying to compress PDF's.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `services.stirling-pdf`
2. Attempt to compress a PDF via the web client.
3. Receive the error `Internal Server Error:java.io.IOException: Cannot run program "gs": error=2, No such file or directory`.
4. No compression happens.

### Expected behavior
PDF file compression completes successfully. 

### Screenshots
![git](https://github.com/user-attachments/assets/5c6059ac-64db-495b-9f63-b0e3568a319b)

### Notify maintainers
@DCsunset

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11.20240916.99dc878`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-22.11"`
 - channels(ecm): `""`
 - nixpkgs: `/nix/store/cjz8w4dgc3rd2n3dqv5c208vygndjyba-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343715
