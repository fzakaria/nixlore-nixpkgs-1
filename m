From: "hackrdotsh" <hackrdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Tue, 16 Dec 2025 10:24:03 +0000
Message-ID: <413039.c3659823025@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-3659823025
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally also have no issue with the increased space used on the /boot partition

Although I agree with this (because most of us have at least 1gb in boot and keep like a total of maybe 8 generations max), I do think the correct implementation should be pushed for instead. There's already lanzaboote as an alternative for the time being which works for all (most?) other use cases. 

The lanzaboote implementation can be used to influence the limine implementation potentially, though I'm not sure how useful this would be for other OSes that use limine since I don't think most of them would have more than a single "generation". It adds more complexity for limine and it's really only useful for NixOS afaik.
