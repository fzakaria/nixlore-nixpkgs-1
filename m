From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fix GTK4 apps relying on gtk-update-icon-cache
Date: Mon, 08 Apr 2024 19:48:16 +0000
Message-ID: <302605.c2043527541@nixpkgs.nixlore.dev>
In-Reply-To: <302605@nixpkgs.nixlore.dev>
References: <302605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302605#issuecomment-2043527541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is correct.

On Mon, 8 Apr 2024, 21:46 Alex Shpilkin, ***@***.***> wrote:

> @linsui <https://github.com/linsui> Right, I can ape the patch, I’m just
> trying to understand what’s being fixed (and going to need to explain that
> to the maintainer).
>
> So if I’ve understood this correctly: there is gtk-update-icon-cache in
> Gtk 3 and gtk4-update-icon-cache in Gtk 4, and they maintain largely the
> same thing in compatible ways, so we want people to stop calling the Gtk 3
> tool by name when they are building/installing a Gtk≠3 app (because pulling
> in Gtk 3 as a dependency is silly).
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/302605#issuecomment-2043524370>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY42ADMUYUMODEETYSLY4LXYDAVCNFSM6AAAAABF46U4FCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDANBTGUZDIMZXGA>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
