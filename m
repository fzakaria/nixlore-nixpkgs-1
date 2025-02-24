From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socat: 1.8.0.2 -> 1.8.0.3
Date: Mon, 24 Feb 2025 19:07:24 +0000
Message-ID: <384094.r2638176385@nixpkgs.nixlore.dev>
In-Reply-To: <384094@nixpkgs.nixlore.dev>
References: <384094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384094#pullrequestreview-2638176385
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

#### Review per https://github.com/NixOS/nixpkgs/tree/0196c0175e9191c474c26ab5548db27ef5d34b05/pkgs#package-updates

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on *x86-64*
- [x] executables tested on *x86-64*
- [ ] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [ ] patches that are remotely available are fetched rather than vendored

More tests:

- [x] `socat tcp-listen:12345 -` works fine
- [x] `socat pty,link=/dev/modem,ignoreeof /dev/null,ignoreeof` works fine (used by one of my vm tests to simulate a broken serial modem)

Reviewed-by: Yarny0 <Yarny0@users.noreply.github.com>
