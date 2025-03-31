From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Mon, 31 Mar 2025 14:44:48 +0000
Message-ID: <392737.c2766471110@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2766471110
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on main off in my branch, and got:

```
error: hash mismatch in fixed-output derivation '/nix/store/f7nlk1b5c1a3rbjaf6w21b043ahdiq90-anki-25.02-offline-cache.drv':
        likely URL: (unknown)
         specified: sha256-HOluQh3hBi97N4B1rQ3SeG8kq3TcaPpHoem6qpy4UmE=
            got:    sha256-Is0YgqqVbXwuy1vNt1BkOeviwcAB5UKHTDoBReOyV54=
```

I don't think we can go with this FOD if it's going to change more often than "almost never", so I've moved this into draft while I think about how to fix this properly.
