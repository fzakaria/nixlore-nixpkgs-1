From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Thu, 21 Mar 2024 01:28:00 +0000
Message-ID: <297487.c2011019788@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2011019788
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `-DBTOP_RSMI_STATIC=<ON\|OFF>`  | Build and link the ROCm SMI library statically (OFF by default)

1. https://github.com/NixOS/nixpkgs/pull/296468 uses the shared library instead; does that work for you?
1. Upstream is broken/uses README instead of `find_package` to locate `rocm_smi_lib`: https://github.com/aristocratos/btop/blob/c767099d765b0094c50b8c66030aeacff26f56ef/README.md?plain=1#L383-L387
