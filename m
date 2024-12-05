From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_1: remove
Date: Thu, 05 Dec 2024 00:30:26 +0000
Message-ID: <358811.c2518835165@nixpkgs.nixlore.dev>
In-Reply-To: <358811@nixpkgs.nixlore.dev>
References: <358811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358811#issuecomment-2518835165
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.1 is probably not going anywhere and is going to be maintained in various
places.

Nonetheless, I do not plan to maintain ZFS anymore in nixpkgs. So I think
it's the right choice to deprecate it until someone wants to pick up that.

By the way, this is missing the removal of the series specific file.

Le jeu. 5 déc. 2024, 01:25, Adam C. Stephens ***@***.***> a
écrit :

> Yet, https://github.com/openzfs/zfs/releases/tag/zfs-2.1.16
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/358811#issuecomment-2518829260>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRFVKCSCF723ZEQ5DP32D6MPDAVCNFSM6AAAAABSMVBO32VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDKMJYHAZDSMRWGA>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
