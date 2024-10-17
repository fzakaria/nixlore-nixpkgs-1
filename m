From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bitwarden
Date: Thu, 17 Oct 2024 00:45:58 +0000
Message-ID: <349173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349173
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add bitwarden to your packages using 24.05 or unstable
2. Rebuild OS and wait for bitwarden to compile

### Build log

https://gist.github.com/JeffLabonte/5088fad4be880f5b08c59f49aa3ac196

### Additional context

I tried with stable and unstable channels and it doesn't build for both.

### Notify maintainers

@amarshall

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
   ❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jvr4c9nb6xzw365px5gxh34sk88fqa7w-nix-info
copying path '/nix/store/jvr4c9nb6xzw365px5gxh34sk88fqa7w-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nix-snapd, nixos"`
 - nixpkgs: `/home/jflabonte/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349173
