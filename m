From: "alienman5k" <alienman5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bruno tabs show unnecessary scrollbar on Darwin systems making the UI to look bad
Date: Tue, 02 Jul 2024 23:04:14 +0000
Message-ID: <324176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324176
X-GitHub-Login: alienman5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When a request is open in a tab a scrollbar-width: thin; is applied to the globalStyle.css. This is making the UI to look pretty ugly and it is more noticeable using dark color theme (see attached file for reference)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install bruno app on MacOS systems
2. Open installed bruno App
3. Change bruno to dark color scheme
4. Open or create a new Request
5. Notice how there is some white background around the tab.

### Expected behavior
The scrollbar css should not be there, even the css in bruno mentions that is intended for non darwin systems:
https://github.com/usebruno/bruno/blob/bd61e453eeba2155647bf7abe9757a43398d601f/packages/bruno-app/src/globalStyles.js#L171

### Screenshots
https://github.com/NixOS/nixpkgs/assets/64812999/0e3f042f-bb36-4f9c-9d30-84add668e12c

### Additional context
Add any other context about the problem here.

### Notify maintainers
@gepbird @kashw2 @lucasew @mattpolzin @water-sucks

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(imarmole): `"home-manager, nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/Users/imarmole/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324176
