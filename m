From: "Dehumanizer77" <Dehumanizer77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discourse 3.2.2 with NixOS 24.05 does not load properly
Date: Wed, 12 Jun 2024 12:39:26 +0000
Message-ID: <319313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319313
X-GitHub-Login: Dehumanizer77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading to nixos 24.05, discourse service is running, but the web frontend only shows loading progressbar (pulsing color circles) and nothing happens.

### Steps To Reproduce
Steps to reproduce the behavior:
1. upgrade to NixOS 24.05 and Discourse 3.2.2

### Expected behavior
Website should load normally. 

### Screenshots
![Untitled](https://github.com/NixOS/nixpkgs/assets/1876451/af7f9d2b-405f-4a4e-ad98-854c93cfa411)


### Additional context
The only error in the console is the one on the screenshot I have provided, so I suppose it's connected to that. 
The website was running fine before the upgrade. This is our staging instance where I always deploy new versions first and on our production one, the older discourse with nixos 23.11 is still working. Server-side, I don't see any errors, the discourse service seems to be running without any errors.

### Notify maintainers
@talyz 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319313
