From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg Crash: Intermittent Crashes during GUI Session
Date: Fri, 17 Nov 2023 13:07:04 +0000
Message-ID: <268099.c1816391851@nixpkgs.nixlore.dev>
In-Reply-To: <268099@nixpkgs.nixlore.dev>
References: <268099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268099#issuecomment-1816391851
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why you pinged me... anyway, it looks like there's an allocation failing inside this `dri2_dup_image` function. This is part of crocus, which seems to be the DRI driver for new intel integrated GPUs.

I doubt anyone here will be able to fix whatever this is. You will probably have a better chance if you report this in the mesa [issue tracker](https://gitlab.freedesktop.org/mesa/mesa/-/issues).
