From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Thu, 21 Mar 2024 21:07:12 +0000
Message-ID: <297487.c2013737609@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2013737609
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Slime90 Do have `rocmSupport` set to `true` in your nixpkgs config?
> 
> https://nixos.org/manual/nixpkgs/unstable/#opt-rocmSupport

Yes, I do. I know that the option had an effect because without it the GPU options are not select-able in the btop settings menu, and with it set to true I get the config option.

Now the issue seems to be that btop cannot utilize the library properly, since I get an error for "invalid box names" exactly as reported in https://github.com/aristocratos/btop/issues/784
