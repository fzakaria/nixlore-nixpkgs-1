From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_rpi5: init at 6.1.63-stable_20231123
Date: Sun, 28 Jan 2024 18:24:27 +0000
Message-ID: <284391.c1913682213@nixpkgs.nixlore.dev>
In-Reply-To: <284391@nixpkgs.nixlore.dev>
References: <284391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284391#issuecomment-1913682213
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, this isn't a *new* kernel, just building an existing one with
a different config....

Adding it to nixos-hardware isn't an amazing option, since compiling the
kernel on-device takes several hours.

On Sun, Jan 28, 2024, 5:08 AM Alyssa Ross ***@***.***> wrote:

> There's this note in linux-kernels.nix about not adding new vendor kernels:
>
> # NOTE: PLEASE DO NOT ADD NEW VENDOR KERNELS TO NIXPKGS.
> # New vendor kernels should go to nixos-hardware instead.
> # e.g. https://github.com/NixOS/nixos-hardware/tree/master/microsoft/surface/kernel
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/284391#issuecomment-1913541953>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AB7X32IVJ6KC5Y6JSFFEOL3YQYPRPAVCNFSM6AAAAABCN2M37CVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSMJTGU2DCOJVGM>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
