From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: 4.98.1 -> 4.98.2
Date: Thu, 27 Mar 2025 11:28:07 +0000
Message-ID: <393462.r2720962064@nixpkgs.nixlore.dev>
In-Reply-To: <393462@nixpkgs.nixlore.dev>
References: <393462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393462#pullrequestreview-2720962064
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64* (after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d))
- [ ] executables tested on *x86-64*
- [ ] all depending packages build
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

More (built after cherry-picking onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/698214a32beb4f4c8e3942372c694f40848b360d)):

- [x] with proper config file, exim accepts emails via SMTP port 25 and forwards them via `local_delivery` to dovecot

This looks good and it works for me!

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
