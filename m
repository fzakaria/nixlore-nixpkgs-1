From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phraze: 0.3.14 -> 0.3.15
Date: Sat, 28 Sep 2024 11:34:37 +0000
Message-ID: <345048.c2380610483@nixpkgs.nixlore.dev>
In-Reply-To: <345048@nixpkgs.nixlore.dev>
References: <345048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345048#issuecomment-2380610483
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me on x86_64-linux:

```shell
$ ./result/bin/phraze --version
phraze 0.3.15
$ ./result/bin/phraze
along-details-prolific-leave-barrier-stare-accounted
$ ./result/bin/phraze -S -s _b -t
Gave(Shield5Bank5Target&Crosses6Dividends{Linen{Hid
```

@NixOS/nixpkgs-merge-bot merge
