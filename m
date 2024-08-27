From: "xtofalex" <xtofalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 13:29:40 +0000
Message-ID: <337288.c2312569217@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312569217
X-GitHub-Login: xtofalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have more details on this cycle ?

Christophe

> Le 27 août 2024 à 15:15, Fedi Jamoussi ***@***.***> a écrit :
>
>
> Thanks, I tried to build with the new changes, but I get the following error both for Linux and MacOS (full log <https://github.com/eljamm/nix-rust-debug-info/actions/runs/10578278031/job/29308042960#step:5:1663>):
>
> error: cycle detected in build of '/nix/store/rrjxiqm4ax0x2bx0kvbgvil0i0x1fwky-naja-0-unstable-2024-08-27.drv' in the references of output 'lib' from output 'out'
> Removing the outputs, the package build fine.
>
> —
> Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312534220>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AA3XTELI3DID2ONJXP7NDATZTR3YFAVCNFSM6AAAAABNCVTZYKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDGMJSGUZTIMRSGA>.
> You are receiving this because you were mentioned.
>
