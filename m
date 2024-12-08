From: "nbCloud91" <nbCloud91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Issue: avante-nvim plugin unable to find dependencies
Date: Sun, 08 Dec 2024 04:49:23 +0000
Message-ID: <362833.c2525417341@nixpkgs.nixlore.dev>
In-Reply-To: <362833@nixpkgs.nixlore.dev>
References: <362833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362833#issuecomment-2525417341
X-GitHub-Login: nbCloud91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that seems to be the case. Oh and that nui error detected was
because I was trying to require 'nui' needlessly.

On Sun, 8 Dec, 2024, 3:04 am Reinis Taukulis, ***@***.***>
wrote:

> btw, @nbCloud91 <https://github.com/nbCloud91>, i'm pretty sure you don't
> have to specify the required dependencies in your config (nui-nvim,
> plenary-nvim, dressing-nvim).
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/362833#issuecomment-2525317332>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ARRS7GT5SUKBLYKLSPVNMAD2ENSWBAVCNFSM6AAAAABTGIZNZ6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDKMRVGMYTOMZTGI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
