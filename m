From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_jit.pkgs.postgis: fix build on darwin
Date: Thu, 19 Sep 2024 12:48:52 +0000
Message-ID: <342369.c2360898512@nixpkgs.nixlore.dev>
In-Reply-To: <342369@nixpkgs.nixlore.dev>
References: <342369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342369#issuecomment-2360898512
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaks on the community builder with

Odd. I tested it there as well. But I get a different hash, too:

```
% nix-build --argstr system aarch64-darwin -A postgresql_16_jit.pkgs.postgis
/nix/store/xv0sh44p7mi73wgplz6p81lalkififbg-postgis-3.4.2
```

Are you testing aarch64 or x86-64 for darwin?

> `failed: derivation contains an illegal reference specifier 'doc'`

Never seen that before. Hmm...
