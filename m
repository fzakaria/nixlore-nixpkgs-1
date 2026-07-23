From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: GTK 2 removal
Date: Thu, 23 Jul 2026 21:15:44 +0000
Message-ID: <410814.c5063510770@nixpkgs.nixlore.dev>
In-Reply-To: <410814@nixpkgs.nixlore.dev>
References: <410814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410814#issuecomment-5063510770
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@fufexan](https://github.com/fufexan)
> 
>     * `linux-enable-ir-emitter` (via `python3Packages.opencv4Full`)

FWIW linux-enable-ir-emitter uses gtk3, but I can help with the removal of gtk2 related code from `opencv4Full`.
