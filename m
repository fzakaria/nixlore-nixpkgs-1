From: "lordpaijo" <lordpaijo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing gmenu and gtop library gnome extension problem
Date: Thu, 08 Aug 2024 15:04:08 +0000
Message-ID: <325497.c2276054919@nixpkgs.nixlore.dev>
In-Reply-To: <325497@nixpkgs.nixlore.dev>
References: <325497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-2276054919
X-GitHub-Login: lordpaijo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to install clutter with a specific version

On Thu, 8 Aug 2024, 21:59 Jalil Arfaoui, ***@***.***> wrote:

> @honnip <https://github.com/honnip> I tried with
>
>     desktopManager.gnome.sessionPath = [ pkgs.gtop ];
>
> then I had an error that Clutter was not found, so I tried this
>
>     desktopManager.gnome.sessionPath = [ pkgs.gtop pkgs.clutter pkgs.clutter-gtk];
>
> but I still have this when I try to open the options :
>
> image.png (view on web)
> <https://github.com/user-attachments/assets/3bf7ca86-1e7a-4086-800b-195f18e10e94>
>
> So I’ve made progress with desktopManager.gnome.sessionPath but something
> is still missing …
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/325497#issuecomment-2276042094>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/BJWTRKQM3VHFMWWRG25REYTZQOBTRAVCNFSM6AAAAABKQQOAW6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDENZWGA2DEMBZGQ>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
