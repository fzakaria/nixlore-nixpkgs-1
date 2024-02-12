From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nerdfonts
Date: Mon, 12 Feb 2024 06:54:11 +0000
Message-ID: <288074.c1938139025@nixpkgs.nixlore.dev>
In-Reply-To: <288074@nixpkgs.nixlore.dev>
References: <288074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288074#issuecomment-1938139025
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note also the comment at the `meta`:

```
    hydraPlatforms = []; # 'Output limit exceeded' on Hydra
```

You might have a `tmp` file system issue - see also:

https://github.com/NixOS/nix/issues/7154
