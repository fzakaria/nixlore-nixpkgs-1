From: "why-not-try-calmer" <why-not-try-calmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Brave installable web sites (Progressive Web App) are garbage collected unbeknowst to the user
Date: Wed, 29 Nov 2023 13:39:37 +0000
Message-ID: <270938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270938
X-GitHub-Login: why-not-try-calmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Brave installable web sites (Progressive Web App) are garbage collected unbeknowst to the user.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go to any installable website (i.e. a website exposing a manifest.json so that browsers that support it will offer the user to install.
2. Install the app / website.
3. After some time (for me it happened within a few days or weeks, with a few reboots) the web apps / PWAs will be garbage collected. That is, they won't feature anymore in one's DE application launcher, and won't be callable outside of `brave://apps/`.

### Expected behavior
Once installed, unless manually uninstalled, PWAs should persist for as long as the browser that installed them (i.e. Brave).

### Screenshots
None needed I think.

### Additional context
I mentioned this problem on https://discourse.nixos.org/t/chromium-based-installed-apps-pwa-sometimes-accidentally-garbage-collected/35700/9 and @jtojnar mentioned a promising fix used for flaptaks.

### Notify maintainers

@nasirhm @JeffLabonte @rht @uskudnik

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info
copying path '/nix/store/kajzlkh8kydmflf8ir8iid9ig0zrd90n-nix-info' from 'https://cache.nixos.org'...

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 24.05 (Uakari), 24.05pre553283.8cfef6986adf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixpkgs"`
 - channels(hades): `""`
 - nixpkgs: `/home/hades/.nix-defexpr/channels/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270938
