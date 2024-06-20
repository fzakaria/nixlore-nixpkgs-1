From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodePackages.webtorrent-cli
Date: Thu, 20 Jun 2024 16:49:08 +0000
Message-ID: <321300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321300
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nodePackages.webtorrent-cli

### Build log

Cf. [the full log](https://gist.github.com/samueltardieu/ef3693ac40bd0da3c5c112e4da0dd15b).
```
npm ERR! code 1
npm ERR! path /nix/store/swz0bgghdfa6h8dmrzlprv1sjihnhf8a-webtorrent-cli-5.1.0/lib/node_modules/webtorrent-cli/node_modules/node-datachannel
npm ERR! command failed
npm ERR! command sh -c prebuild-install -r napi || (npm install --ignore-scripts --production=false && npm run _prebuild)
npm ERR! prebuild-install warn install getaddrinfo EAI_AGAIN github.com
npm ERR! npm WARN config production Use `--omit=dev` instead.
npm ERR! npm ERR! code ENOTCACHED
npm ERR! npm ERR! request to https://registry.npmjs.org/prebuild-install failed: cache mode is 'only-if-cached' but no cached response is available.
npm ERR! 
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.11 (Vicuna), 24.11.20240613.e9ee548`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/home/sam/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321300
