From: "laycookie" <laycookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading to unstable is causing system to be stuck on the boot screen
Date: Thu, 29 Aug 2024 01:21:17 +0000
Message-ID: <338069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338069
X-GitHub-Login: laycookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
System is stuck on boot when upgraded to unstable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to unstable

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
From what I assume this is a driver issue with NVIDIA 1000 series graphics card, I have gtx 1080 in my computer. I have my drivers set to `nvidiaPackages.stable`

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
IMPORTANT NOTE: I had to downgrade from unstable to 24.05 in order to run nix-info, otherwise I'm unable to access the console.


```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.44, NixOS, 24.05 (Uakari), 24.05.20240805.883180e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/79j6vc975md1w3f2fgli3xw657zyxxyc-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338069
