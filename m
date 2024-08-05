From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix permission error during first startup
Date: Mon, 05 Aug 2024 08:00:23 +0000
Message-ID: <331296.c2268422307@nixpkgs.nixlore.dev>
In-Reply-To: <331296@nixpkgs.nixlore.dev>
References: <331296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331296#issuecomment-2268422307
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure the failed darwin check has anything to do with this PR:

```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/xi9dy0c4nil90jpia3pfng1zrj6b6pyd-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
```

I only changed a nixos module, it shouldn't even be built on macOS.
