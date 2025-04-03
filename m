From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Thu, 03 Apr 2025 03:59:55 +0000
Message-ID: <392737.c2774434985@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2774434985
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got another hash mismatch on my rebuild today

```
error: hash mismatch in fixed-output derivation '/nix/store/ylym4qdi77vykd4jm2xa59zrlslrqris-anki-25.02-offline-cache.drv':
        likely URL: (unknown)
         specified: sha256-HOluQh3hBi97N4B1rQ3SeG8kq3TcaPpHoem6qpy4UmE=
            got:    sha256-stv8/Hx1Nf9cms5/+hFm7ZyDkSk3oyTPPIT4QzLzGMo=
```

Yup, the current FOD is definitely wrong :/
