From: "George-Miao" <George-Miao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to open link in plex-desktop
Date: Wed, 16 Oct 2024 22:53:42 +0000
Message-ID: <349158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349158
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When clicking on any links in `plex-desktop`, an error occurred saying
```
XPCOMGlueLoad error for file /nix/store/9mi39p4nkj66lv5y4qyy09kxdfpgrb1d-firefox-130.0/lib/firefox/libmozgtk.so:
/nix/store/cdnwvy5zyh6la8x1cal00xmvsj8x3dai-wayland-1.23.1/lib/libwayland-cursor.so.0: undefined symbol: wl_proxy_marshal_flags
Couldn't load XPCOM.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. open `plex-desktop` from unstable nixpkgs in command line
2. click on sign in at top right of the app
3. click on sign in
4. nothing happens, an error was printed

### Expected behavior
Sign in/sign up link should be opened in browser.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@detroyejr

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240911.4f807e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/2pw5bsq1r80lcvvh2wp89m142nln1zpl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349158
