From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Mon, 30 Jun 2025 16:45:39 +0000
Message-ID: <419322.c3019946297@nixpkgs.nixlore.dev>
In-Reply-To: <419322@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#issuecomment-3019946297
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream would probably be interested in taking the CC, AR and RANLIB changes

In that case do you want me to rewrite that patch so that it defaults back to `cc` is `$CC` isn't set (same with AR and RANLIB)? Like this:

```bash
c="${CC:-cc}"
```
