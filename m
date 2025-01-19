From: "patata3000" <patata3000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanata: filtering device doesn't work
Date: Sun, 19 Jan 2025 17:15:05 +0000
Message-ID: <375065.c2600948154@nixpkgs.nixlore.dev>
In-Reply-To: <375065@nixpkgs.nixlore.dev>
References: <375065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2600948154
X-GitHub-Login: patata3000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I see thank you ! Sorry for the false bug issue. I'm gonna try when I
get home

On Sun, Jan 19, 2025, 18:12 Lin Jian ***@***.***> wrote:

> I guess it is a user config error: you do not set linux-dev
> /dev/input/by-path/platform-i8042-serio-0-event-kbd in your config file
> ./kanata/kanata.kbd.
>
> Please note this part of the configFile option description:
>
> You can also set it to your own full config file which overrides all other
> kanata module options.
>
> This means when you use configFile = ..., devices = [ ... ] has no
> effect. Maybe we can make that behaviour more explicit. PRs are welcome.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/375065#issuecomment-2600947097>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AEBJSVCEYIZORZXELVZYX4T2LPMGFAVCNFSM6AAAAABVOXFI26VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMMBQHE2DOMBZG4>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
