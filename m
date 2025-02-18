From: "Tarinaky" <Tarinaky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Tue, 18 Feb 2025 02:05:12 +0000
Message-ID: <378845.c2664443488@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664443488
X-GitHub-Login: Tarinaky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an app image so, in theory, all the dependencies should be in the app
image...

The wayland thing might be it, as I am still using x11.

On Tue, 18 Feb 2025, 01:50 Racci, ***@***.***> wrote:

> Seems like a missing dep, related to xorg so could be because im running
> it under wayland or xwayland, ill have to check tonight.
>
> i also noticed there aren't any additional provided dependencies, might
> you have some packages installed manually which are getting used?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664427815>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABNNK6XKJIT3BPV2U5H7CD2QKGX7AVCNFSM6AAAAABWKPVYEKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNRUGQZDOOBRGU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
> [image: DaRacci]*DaRacci* left a comment (NixOS/nixpkgs#378845)
> <https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664427815>
>
> Seems like a missing dep, related to xorg so could be because im running
> it under wayland or xwayland, ill have to check tonight.
>
> i also noticed there aren't any additional provided dependencies, might
> you have some packages installed manually which are getting used?
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-2664427815>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABNNK6XKJIT3BPV2U5H7CD2QKGX7AVCNFSM6AAAAABWKPVYEKVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMNRUGQZDOOBRGU>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
