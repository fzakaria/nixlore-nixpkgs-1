From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yquake2 - how to configure al
Date: Sat, 06 Jan 2024 19:48:38 +0000
Message-ID: <279228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279228
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It appears openal support might be non-functional in the yquake2 package.
```
------- sound initialization -------
Loading library: /nix/store/dd5q59nkh8n2jq9181c8acwlsyqgngg7-openal-soft-1.22.2/lib/libopenal.so.1
Sys_LoadLibrary failed: /nix/store/dd5q59nkh8n2jq9181c8acwlsyqgngg7-openal-soft-1.22.2/lib/libopenal.so.1: cannot open shared object file: No such file or directory
Loading /nix/store/dd5q59nkh8n2jq9181c8acwlsyqgngg7-openal-soft-1.22.2/lib/libopenal.so.1 failed! Disabling OpenAL.
ERROR: OpenAL failed to initialize.
Starting SDL audio callback.
SDL audio driver is "alsa".
SDL audio initialized.
Sound sampling rate: 44100
------------------------------------
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#yquake2`
2. Observe failure to load openal driver.

### Expected behavior
It loads the openal library.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The path `

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279228
