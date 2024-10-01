From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages, vimPlugins: update on 2024-09-30
Date: Tue, 01 Oct 2024 20:05:45 +0000
Message-ID: <345555.c2386959425@nixpkgs.nixlore.dev>
In-Reply-To: <345555@nixpkgs.nixlore.dev>
References: <345555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345555#issuecomment-2386959425
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `dkjson` fails:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/xldxkrh87vnxpdm3si720c49771jmrva-dkjson-2.8.tar.gz.drv':
>         likely URL: http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz
>          specified: sha256-CfpgoEECteMiqwa51Zt6oPKcChnHVCFfikHzoWT5SUs=
>             got:    sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=
> ```

weird... I used to get that on previous updates but didn't get it this update so I assumed something changed.
