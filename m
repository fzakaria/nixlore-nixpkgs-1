From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: don't inherit jitsi-meet's knownVulnerabilities
Date: Mon, 19 Aug 2024 09:14:28 +0000
Message-ID: <335753.c2296074579@nixpkgs.nixlore.dev>
In-Reply-To: <335753@nixpkgs.nixlore.dev>
References: <335753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335753#issuecomment-2296074579
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 335753` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- element-desktop
- element-desktop-wayland
- element-web (element-web-unwrapped)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

element-desktop-wayland:

Package is missing maintainers.
If the package is using runCommand please make sure to inherit or list one or more maintainers.

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;

got build log for '/nix/store/30bbaj2jri5w5a1jxb9q9cmaswrsx1q2-element-desktop' from 'daemon'
When evaluating attribute ‘element-desktop-wayland’:
warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders/default.nix:475:7:
```
    |
475 |     , paths
    |       ^
```
