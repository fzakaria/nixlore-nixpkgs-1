From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xgcc
Date: Tue, 26 Mar 2024 16:15:11 +0000
Message-ID: <299240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299240
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

```bash
nix run -L nixpkgs#nix-info 2> build.log
```

### Build log

https://gist.github.com/Pandapip1/1f199700f6c6cfaa5238c8b3522a8bb7

### Additional context

```
```console
gavinjohn@login:/ref/djslab/software $ cat ~/.config/nix/nix.conf 
experimental-features = nix-command flakes
use-xdg-base-directories = true
require-sigs = false
store = local?store=/ref/djslab/software/nix/store&state=/ref/djslab/software/nix/state&log=/scratch/djslab/nix/log
ssl-cert-file = /etc/ssl/certs/ca-bundle.crt
substituters = https://cache.nixos.org/
trusted-substituters = https://cache.nixos.org/
fallback = true
http-connections = 0
gavinjohn@login:/ref/djslab/software $ cat ~/.config/nix/channels 
https://nixos.org/channels/nixpkgs-unstable nixpkgs
gavinjohn@login:/ref/djslab/software $ which nix
/ref/djslab/software/usr/local/bin/nix
gavinjohn@login:/ref/djslab/software $ nix --version
nix (Nix) 2.21.1
gavinjohn@login:~ $ nix run -L nixpkgs#nix-info 2> build.log
gavinjohn@login:~ $ 
```

### Notify maintainers

@ericson2314

### Metadata

N.A. `nix-info` is the package I'm trying to install in the first place.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299240
