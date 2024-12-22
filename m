From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nerdfonts - error: cannot download UbuntuMono.tar.xz from any mirror
Date: Sun, 22 Dec 2024 12:36:56 +0000
Message-ID: <367360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367360
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

```
curl: (35) TLS connect error: error:00000000:lib(0)::reason(0)
error: cannot download UbuntuMono.tar.xz from any mirror
error: builder for '/nix/store/qbqg1w5xd8191pqmpnb38v6yc26l1dwr-UbuntuMono.tar.xz.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/UbuntuMono.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:11 --:--:--     0
       > curl: (35) TLS connect error: error:00000000:lib(0)::reason(0)
       > error: cannot download UbuntuMono.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/qbqg1w5xd8191pqmpnb38v6yc26l1dwr-UbuntuMono.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/y4hjf311klmnqi49df6pn9f9b3al5ak6-nerdfonts-3.2.1.drv' failed to build

```

## Steps To Reproduce

Steps to reproduce the behavior:

1. nix-shell -p nerdfonts

## Expected behavior

FInish the setup

## Screenshots

## Additional context

```
trying https://github.com/ryanoasis/nerd-fonts/releases/download/v3.2.1/UbuntuMono.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:03 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:04 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:05 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:06 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:07 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:08 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:10 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:11 --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:11 --:--:--     0
curl: (35) TLS connect error: error:00000000:lib(0)::reason(0)
error: cannot download UbuntuMono.tar.xz from any mirror

```
## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 24.11 (Vicuna), 24.11.20241219.b47fd6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/26h92s5nj1h7ky9bk6yf71am5zc121j8-source`
```

## Notify maintainers

@doronbehar 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367360
