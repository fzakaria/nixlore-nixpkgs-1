From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bluetooth: Allow to enable experimental features
Date: Wed, 05 Jun 2024 08:51:46 +0000
Message-ID: <317048.c2149245660@nixpkgs.nixlore.dev>
In-Reply-To: <317048@nixpkgs.nixlore.dev>
References: <317048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317048#issuecomment-2149245660
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fooker I think in current implementation of the module it's possible to enable these via the [config](https://github.com/bluez/bluez/blob/cbe4144dea6fde87e13016c2861c9ba5f75f716f/src/main.conf#L125-L127) without changing the arguments 🙂 This works for me on bluez `5.75`:
> 
> ```
>   hardware = {
>     bluetooth = {
>       enable = true;
>       settings.General.Experimental = true;
>     };
>   };
> ```

Oh, I missed that. Thanks.
