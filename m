From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tigerbeetle: init module
Date: Fri, 19 Jan 2024 20:28:08 +0000
Message-ID: <279511.r1833553925@nixpkgs.nixlore.dev>
In-Reply-To: <279511@nixpkgs.nixlore.dev>
References: <279511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279511#pullrequestreview-1833553925
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] module path fits the guidelines
- [x] module tests succeed on x86_64-linux
  - i ran a VM and followed journalctl
- [x] options have appropriate types
- [x] options have default
- [x] options have example
- [x] options have descriptions
- [x] No unneeded package is added to `environment.systemPackages`
- [x] `meta.maintainers` is set
- [x] module documentation is declared in `meta.doc`

LGTM, just a minor nit

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
