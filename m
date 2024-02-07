From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-remote-desktop: Allow enabling VNC support
Date: Wed, 07 Feb 2024 09:27:36 +0000
Message-ID: <286867.c1931625586@nixpkgs.nixlore.dev>
In-Reply-To: <286867@nixpkgs.nixlore.dev>
References: <286867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286867#issuecomment-1931625586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have decided to not ship it as per upstream recommendations:
https://github.com/NixOS/nixpkgs/commit/e9282f5ab9f829576faa9cfa7f90f1c2d83b9f59

Unless something changed, I would recommend people who need it to enable it
locally with an overlay.

On Wed, 7 Feb 2024 at 03:27, Shea Levy ***@***.***> wrote:

> @shlevy <https://github.com/shlevy> requested your review on: #286867
> <https://github.com/NixOS/nixpkgs/pull/286867> gnome-remote-desktop:
> Enable VNC support as a code owner.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/286867#event-11726314905>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY35UYW2HTBOGRPM2SLYSLQ7LAVCNFSM6AAAAABC5BC4I2VHI2DSMVQWIX3LMV45UABCJFZXG5LFIV3GK3TUJZXXI2LGNFRWC5DJN5XDWMJRG4ZDMMZRGQ4TANI>
> .
> You are receiving this because your review was requested.Message ID:
> ***@***.***>
>
