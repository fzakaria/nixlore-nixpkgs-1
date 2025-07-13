From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubikey-manager: missing udev rules
Date: Sun, 13 Jul 2025 18:57:43 +0000
Message-ID: <424484.c3067243587@nixpkgs.nixlore.dev>
In-Reply-To: <424484@nixpkgs.nixlore.dev>
References: <424484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424484#issuecomment-3067243587
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have an existing NixOS module that faciliates this stuff? I can see a few modules for YubiKey/Yubico stuff, but I'm not sure how applicable they are. If anyone could confirm whether or not a module exists that'd be great.

If we don't have an applicable module, we should either extend an existing one, or create a new one so that users don't have to mess with `environment.systemPackages` and `services.udev.packages` manually. It's cumbersome.
