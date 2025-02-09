From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nakama: init at 3.26.0
Date: Sun, 09 Feb 2025 10:40:44 +0000
Message-ID: <378552.c2646170275@nixpkgs.nixlore.dev>
In-Reply-To: <378552@nixpkgs.nixlore.dev>
References: <378552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378552#issuecomment-2646170275
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also got a hash mismatch:

```
error: hash mismatch in fixed-output derivation '/nix/store/ka81l500m5y3nyyriwyk914km1x2q4cb-source.drv':
        likely URL: https://github.com/heroiclabs/nakama/archive/refs/tags/v3.26.0.tar.gz
         specified: sha256-x5gT/mYVaYdeor+U37z1MjJ6zmb7yep/2tVJYgGXPYo=
            got:    sha256-so8N2gk4TfeJy30XxiXH7utXs8InvnXm68ZoSvFykQk=
```
