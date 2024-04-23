From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Tue, 23 Apr 2024 07:58:52 +0000
Message-ID: <296686.c2071666084@nixpkgs.nixlore.dev>
In-Reply-To: <296686@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#issuecomment-2071666084
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem to be directly related to this change, the error does not come from the grocy derivation which is the only touched here.

```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/033j5c2xsbz7qw4pbvvpj7xmzl0ijdrb-audit-disable.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
```

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/zz5knj1m69pmn42fvsmjvcsp4psyxhpv-append-initrd-secrets.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}
```
