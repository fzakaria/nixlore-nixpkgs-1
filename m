From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.22.0 -> 1.24.0 / libmbim: 1.30.0 -> 1.32.0
Date: Sun, 08 Jun 2025 21:21:20 +0000
Message-ID: <414699.c2954281753@nixpkgs.nixlore.dev>
In-Reply-To: <414699@nixpkgs.nixlore.dev>
References: <414699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414699#issuecomment-2954281753
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Additionally, since this causes a mass rebuild, it should [target the staging branch](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2025-06-07T11%3A31%3A32Z#branch-conventions).

Thanks for your review & for this reminder, I changed that. I also separated the updates into two commits.

> For the newly introduced [setup scripts](https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/commit/04d826f563a497f2af0557982cdfae7586ca8efb), adding a NixOS module option like we do for [unlock scripts](https://github.com/NixOS/nixpkgs/blob/097c554d0c447c2b67cda9ca56ee9a47a57b6f58/nixos/modules/services/networking/modemmanager.nix#L30-L52) might be convenient but we can always add it later if someone wants it.

I would also say this can be added later on. I am currently thinking about if I could do that, but I would also like to push this via separate PRs.
