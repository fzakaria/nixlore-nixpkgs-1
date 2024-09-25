From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: light.src
Date: Wed, 25 Sep 2024 17:30:15 +0000
Message-ID: <344482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344482
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

`nix build nixpkgs/212c9887a784ccab43465260bf1d110f0e68c90f#light.src --rebuild`

### Build log
```
error: builder for '/nix/store/86d4irx7npksrmy7g27lhhfxrx9vp4fi-source.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://github.com/haikarainen/light/archive/v1.2.2.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/86d4irx7npksrmy7g27lhhfxrx9vp4fi-source.drv'.
error: 
```
### Additional context

Original repository missing.

Arch uses [https://gitlab.com/dpeukert/light]( https://gitlab.com/dpeukert/light)

### Notify maintainers

@puffnfresh @dtzWill

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.20240916.086b448`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - nixpkgs: `/nix/store/qkzr5clkyq7j6n43qs5ff73in6c3wacv-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344482
