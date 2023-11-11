From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki-init service fails when using sqlite
Date: Sat, 11 Nov 2023 02:25:33 +0000
Message-ID: <266761.c1806634955@nixpkgs.nixlore.dev>
In-Reply-To: <266761@nixpkgs.nixlore.dev>
References: <266761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266761#issuecomment-1806634955
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just noticed that this isn't shell quoted either. I named my wiki "Something Wiki" and was having trouble loggin in as admin. However, my admin was called "Wiki"...
https://github.com/NixOS/nixpkgs/blob/f32145f2e437123a7aaf6263678aed961068920d/nixos/modules/services/web-apps/mediawiki.nix#L622

Maybe a placeholder can be used here since the wiki name is specified in `LocalSettings.php` anyways.
