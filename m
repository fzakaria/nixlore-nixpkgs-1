From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal install cd.iso can't be built with `nixpkgs.config.contentAddressedByDefault = true;`
Date: Mon, 16 Oct 2023 23:21:50 +0000
Message-ID: <261512.c1765416073@nixpkgs.nixlore.dev>
In-Reply-To: <261512@nixpkgs.nixlore.dev>
References: <261512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261512#issuecomment-1765416073
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if something like

```
nix-repl> pkgs.lib.isDerivation pkgs.busybox
true
```

would be a reasonable short-cut to allow as well.
