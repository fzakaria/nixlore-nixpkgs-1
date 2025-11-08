From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop deprecated Yubico packages
Date: Sat, 08 Nov 2025 03:27:15 +0000
Message-ID: <414651.c3505719448@nixpkgs.nixlore.dev>
In-Reply-To: <414651@nixpkgs.nixlore.dev>
References: <414651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414651#issuecomment-3505719448
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update, I suspected they would be necessary for some hardware. If we plan to drop `yubikey-personalization`, then we should rip out the udev rules and keep them standalone somewhere, maybe in a separate derivation or in a NixOS module.
