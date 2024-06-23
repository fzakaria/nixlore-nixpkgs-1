From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio5: 5.18 -> 5.19
Date: Sun, 23 Jun 2024 15:52:32 +0000
Message-ID: <321780.c2185077054@nixpkgs.nixlore.dev>
In-Reply-To: <321780@nixpkgs.nixlore.dev>
References: <321780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321780#issuecomment-2185077054
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get that to work without the redirect? It looks like they’ve implemented a form of CSRF protection to ensure you don’t link directly, but I could be wrong.

On Sun, Jun 23, 2024 at 15:13, Pol Dellaiera ***@***.***(mailto:On Sun, Jun 23, 2024 at 15:13, Pol Dellaiera <<a href=)> wrote:

> @drupol commented on this pull request.
>
> ---------------------------------------------------------------
>
> In [pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix](https://github.com/NixOS/nixpkgs/pull/321780#discussion_r1650085293):
>
>>
>    src = fetchurl {
> -    url = "https://downloads.bitwig.com/stable/${version}/${pname}-${version}.deb";
> -    sha256 = "sha256-KxNLae/uTYL1m/X+/7wr7hhKfw31NpB9Mw9RzfrTuus=";
> +    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${version}/installer_linux/";
>
> How about using the canonical https://downloads-secure.bitwig.com/5.1.9/bitwig-studio-5.1.9.deb ?
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/321780#pullrequestreview-2134289986), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AABCTJJAZYIPKHJM55XLKO3ZI3JXJAVCNFSM6AAAAABJXQAKDKVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDCMZUGI4DSOJYGY).
> You are receiving this because you authored the thread.Message ID: ***@***.***>
