From: "syantea" <syantea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: crash: hakuneko
Date: Mon, 18 Nov 2024 13:57:39 +0000
Message-ID: <356958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356958
X-GitHub-Login: syantea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Package hakuneko crashes with
```
[28952:1118/155302.925779:FATAL:gpu_data_manager_impl_private.cc(894)] The display compositor is frequently crashing. Goodbye.
zsh: trace trap (core dumped)  hakuneko
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. install hakuneko `nix shell nixpkgs#hakuneko`
2. run `hakuneko`
3. wait for ~13s

## Additional context
```console

Usage:
  /nix/store/8mha08md4fmzsxn9s7vk9d9zb92kdwm8-hakuneko-6.1.7/lib/hakuneko-desktop/hakuneko [OPTIONS]

Options:
  -u, --update-url=<URL>      URL to be checked for web-application updates
                              Default: "http://manga-download.github.io/hakuneko/{version}/latest"
  --startup-url=<URL>         URL to the entrypoint of the web-application
                              Default: "hakuneko://cache/index.html"
  -c, --cache-directory=<DIR> Directory where the web-application is stored
                              Default: system's default
  --user-directory=<DIR>      Directory where user settings are stored
                              Default: system's default


--------------
Framework Info
--------------
Electron : 6.1.7
Chrome   : 76.0.3809.146
Node     : 12.4.0


-------------
Configuration
-------------
Update URL           : https://manga-download.github.io/hakuneko/6.1.7/latest
Connector Protocol   : connector
Application Protocol : hakuneko
Startup URL          : hakuneko://cache/index.html
AppCache Directory   : /home/aeru/.cache/hakuneko-desktop
UserData Directory   : /home/aeru/.config/hakuneko-desktop

[29195:1118/155419.021368:FATAL:gpu_data_manager_impl_private.cc(894)] The display compositor is frequently crashing. Goodbye.
zsh: trace trap (core dumped)  hakuneko
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.05 (Uakari), 24.05.20241026.cd3e883`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(ariel): `"nixos-23.11"`
 - nixpkgs: `/nix/store/pq1m6x5ilkm3s841g0z0vyrqvmbxc21v-source`

```
## Notify maintainers

@nloomans

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356958
