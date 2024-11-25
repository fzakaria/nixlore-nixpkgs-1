From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreshRSS shows a warning when no extensions are enabled
Date: Mon, 25 Nov 2024 10:33:58 +0000
Message-ID: <358947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358947
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

FreshRSS started to log a warning on the top of the page. I think it's because I have no extensions enabled.
```

Warning: scandir(/nix/store/0h8bgp76lxg0r0wmqsc3nzbv5b0966xc-freshrss-extensions/share/freshrss//extensions): Failed to open directory: No such file or directory in /nix/store/na0drzgsxbkhjfw1mr8i3ihzn79985gd-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127

Warning: scandir(): (errno 2): No such file or directory in /nix/store/na0drzgsxbkhjfw1mr8i3ihzn79985gd-FreshRSS-1.24.3/lib/Minz/ExtensionManager.php on line 127
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. enable freshrss module without extensions
2. login
3. a warning appears

## Expected behavior

No warnings

## Screenshots

![immagine](https://github.com/user-attachments/assets/e9c975b8-7f69-419f-8ce1-6e20625750bf)

## Additional context

## Metadata
```
- system: `"x86_64-linux"`
- host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11beta709319.20e70feebfdb`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.10`
- channels(root): `"home-manager-24.11.tar.gz, nixos-24.11-small, nixos-unstable"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
## Notify maintainers

@etu @Stunkymonkey

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358947
