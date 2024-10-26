From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 26 Oct 2024 12:53:37 +0000
Message-ID: <347222.c2439573282@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439573282
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ok, so I tried building with `nix-build` instead and it shows the full log while doing it. And looks like my system is killing `rustc` when building `gkrust`, probably because it is using too many resources. I'll try to build it without anything else open to see if it doesn't happen again
> 
> Interesting results! What is the specs of your computer, im curious :p
> 
> EDIT: also can you try compiling just `firefox`? if you get the same issue it is unrelated to this package

I have an i5-9400F with a Radeon RX 5500 XT and 16GB of RAM.

Tried building firefox, and ran into the same issue. I would say it probably is related to RAM since I only have 4GB of swap.

But after building zen from the tty, it built sucessfully.

![Zen Browser](https://github.com/user-attachments/assets/5e126489-d963-477e-ac75-174fe52962e1)

EDIT: Zen Browser is ridiculously fast lol
