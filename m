From: "noahgitsham" <noahgitsham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baudline: fix source url 404
Date: Wed, 07 May 2025 21:39:09 +0000
Message-ID: <404933.c2860455418@nixpkgs.nixlore.dev>
In-Reply-To: <404933@nixpkgs.nixlore.dev>
References: <404933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404933#issuecomment-2860455418
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to run it and it failed like this:
> 
> ```
> $ /nix/store/m0k0a15bvnrpv520mdhnyd95hg55lkmx-baudline-1.08/bin/baudline
> could not open 10x20 font
> could not open 5x7 font
> X Error of failed request:  BadWindow (invalid Window parameter)
>   Major opcode of failed request:  3 (X_GetWindowAttributes)
>   Resource id in failed request:  0x0
>   Serial number of failed request:  509
>   Current serial number in output stream:  510
> ```
> 
> I'm on NixOS 24.11 with GNOME.
> 
> @noahgitsham: Does it run for you?

I believe this is a separate issue. I also get this error on Wayland, but yes it runs fine on X11.

Haven't looked too deep into it, but since it's closed-source, it's not very easy to. Hard to tell if this is an issue with Baudline, XWayland, NixOS, or a combination of the above.
