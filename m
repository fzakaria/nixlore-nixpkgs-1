From: "SeqBra" <SeqBra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.19.0 -> 3.19.4
Date: Wed, 03 Apr 2024 16:17:22 +0000
Message-ID: <295730.c2035035374@nixpkgs.nixlore.dev>
In-Reply-To: <295730@nixpkgs.nixlore.dev>
References: <295730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295730#issuecomment-2035035374
X-GitHub-Login: SeqBra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it's working on your end too! If you ever need to bump the flutter
version on your fork there's an update script inside the flutter nixpkgs
folder

On Wed, Apr 3, 2024, 11:12 AM Ventus ***@***.***> wrote:

> Posterity note (and maybe something to aid newbies like me). Since this PR
> has just been sitting for a while, I was able to grab this bumped version
> by adding in an overlay in my nixos config:
>
> {
>   # ...
>   nixpkgs.overlays = [
>     (self: super: {
>       flutter = (import (builtins.fetchTarball {
>         url = "https://github.com/ethnh/nixpkgs/archive/ad91edc21794a630d72615799a0d51cae868e898.tar.gz";
>       }) {}).flutter;
>     })
>   ];}
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/295730#issuecomment-2035025413>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AOJ2AUPPV2W6DK5IA62CQMDY3QS5NAVCNFSM6AAAAABEVAVYASVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDAMZVGAZDKNBRGM>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
