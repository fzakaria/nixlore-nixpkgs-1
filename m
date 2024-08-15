From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Thu, 15 Aug 2024 03:59:40 +0000
Message-ID: <332423.c2290524892@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2290524892
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a hash mismatch building this on `x86_64-linux`.

```
error: hash mismatch in fixed-output derivation '/nix/store/n06k5gfwlkxfgwg2zal0xqlibgax94js-source.drv':
         specified: sha256-Xu93mSMF+DVAc90ma4cOM7bJSb2wOpRfm6w5pCGl+oQ=
            got:    sha256-RhczE44qTWpB1rzAKk5m/rEfhFNu7aXIzfKXpTxzO+o=
```
