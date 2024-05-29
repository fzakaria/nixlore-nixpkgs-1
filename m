From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.31.0 -> 1.32.2
Date: Wed, 29 May 2024 08:39:18 +0000
Message-ID: <313092.c2136863163@nixpkgs.nixlore.dev>
In-Reply-To: <313092@nixpkgs.nixlore.dev>
References: <313092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313092#issuecomment-2136863163
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another hash mismatch, weird... I assume you consistently get the same hash, maybe you have some uncommitted changes that causes the hash to be different?

```
error: hash mismatch in fixed-output derivation '/nix/store/z6r6nxvvwgg31vj75gs5hardnbp4zlfp-source.drv':
         specified: sha256-WCMQr9IH3n3T1fVm3rf5zeCMsdYDMuJQVF+83MyTP6k=
            got:    sha256-fX4n6WpkbASu+wFEp4hr3usOCbfKSlZvrEywsN7Xtd0=
error: 1 dependencies of derivation '/nix/store/lp89a8ikra845hvn7r9dcm16lbv13mqq-buf-1.32.2.drv' failed to build
```

@wegank do you have any idea why do we get different hashes?
