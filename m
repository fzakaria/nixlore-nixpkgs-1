From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: apply patch for CVE-2024-3596
Date: Thu, 11 Jul 2024 22:59:53 +0000
Message-ID: <325962.c2224089186@nixpkgs.nixlore.dev>
In-Reply-To: <325962@nixpkgs.nixlore.dev>
References: <325962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325962#issuecomment-2224089186
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: hash mismatch in fixed-output derivation '/nix/store/g33pphjiqwrhdhlzshnpkdkr48jks2xn-?id=f302d9f9646704cce745734af21d540baa0da65f.drv':
>          specified: sha256-F+FQa1Twl8buqc5w4rRY7zS7u2gfptVnFw+qVujOxT8=
>             got:    sha256-6i0cq5YBm2w03yMrdYGaEqe1dTsmokZWOs4WPFX36qo=
> ```

Oh shoot, that was my bad. I forgot to clear a hash from fetchurl which doesn't strip the patch headers. I've updated the hash to the correct value.
