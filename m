From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ppfetch: init at 0.6.0
Date: Sun, 21 Jul 2024 18:19:02 +0000
Message-ID: <328764.c2241733157@nixpkgs.nixlore.dev>
In-Reply-To: <328764@nixpkgs.nixlore.dev>
References: <328764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328764#issuecomment-2241733157
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 328764` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ppfetch

@yael333 can you double the the hash, please this is the error I get
```
error: hash mismatch in fixed-output derivation '/nix/store/881x6m93aq5kc16y9ahh3z8vcb1ax04m-source.drv':
         specified: sha256-v1l+0MNY8aruoljf9jAzgrpgFiKgqdWTdLv4o78a8kU=
            got:    sha256-cyBBOIXRXTydPmA/sGTRu9ktXGj+KLE6r6b7PqoAa50=
```
