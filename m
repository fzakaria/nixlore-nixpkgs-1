From: "alissa-tung" <alissa-tung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `markdown-it-py` provide wrong binary name
Date: Sat, 16 Dec 2023 14:20:34 +0000
Message-ID: <274734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274734
X-GitHub-Login: alissa-tung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at 51a01a7e5515b469886c120e38db325c96694c2f

### Describe the bug
```sh
nix run 'nixpkgs#python311Packages.markdown-it-py'

error: file 'nar/0214x8na3jxnc9d8xyyrmh7rgbk3sigi93pwjvb5kgg9mi7xxv7x.nar.xz' does not exist in binary cache 'https://mirrors.bfsu.edu.cn/nix-channels/store'
error: unable to execute '/nix/store/2xf19xrrhh0q1kqd3mahzd41xk5w4c56-python3.11-markdown-it-py-3.0.0/bin/markdown-it-py': No such file or directory

ls /nix/store/2xf19xrrhh0q1kqd3mahzd41xk5w4c56-python3.11-markdown-it-py-3.0.0/bin/
markdown-it
```
### Expected behavior

`nix run 'nixpkgs#python311Packages.markdown-it-py'` calls `markdown-it`

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

at 51a01a7e5515b469886c120e38db325c96694c2f
```console
nix run "nixpkgs#nix-info" -- -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.0.0, macOS 14.0`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274734
