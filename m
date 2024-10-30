From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DrKonqui unable to find gdb after Plasma 6.2 update
Date: Wed, 30 Oct 2024 09:45:34 +0000
Message-ID: <352333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352333
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Plasma bug reporter used to be able to find GDB before 6.2 update, but not anymore

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to plasma 6.2
2. Wait for something to crash
3. Crash reporter unable to find GDB

### Expected behavior
Assuming gdb's installed in `environment.systemPackages`, it should be able to find it.

### Screenshots
![image](https://github.com/user-attachments/assets/de556f7c-510b-4dfe-add6-040e945159a9)

### Additional context
N/A

### Notify maintainers

### Metadata

---

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2-zen1, NixOS, 24.11 (Vicuna), 24.11.20241020.1997e4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240920_ca3fc169`
 - nixpkgs: `/nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source`

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352333
