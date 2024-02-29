From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added `boot.modprobeConfig.useUbuntuModuleBlacklist`.
Date: Thu, 29 Feb 2024 16:45:05 +0000
Message-ID: <290330.c1971540014@nixpkgs.nixlore.dev>
In-Reply-To: <290330@nixpkgs.nixlore.dev>
References: <290330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290330#issuecomment-1971540014
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ofborg test kernel-generic

sigh.

https://logs.ofborg.org/?key=nixos/nixpkgs.290330&attempt_id=1d0ee1a4-ba23-479c-8ec8-742d61cddc1f

```
       at /ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-4/lib/modules.nix:607:52:
          606|                 (n: value:
          607|                   [{ inherit (module) file; inherit value; }]
             |                                                    ^
          608|                 )
       error: linux 4.14 was removed because it will reach its end of life within 23.11
```

... so it didn't run anything.
