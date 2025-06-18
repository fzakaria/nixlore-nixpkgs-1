From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Wed, 18 Jun 2025 23:18:26 +0000
Message-ID: <414510.rc2155706690@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2155002272@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2155002272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2155706690
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -14,7 +14,6 @@
>    pciutils,
>    pipewire,
>    adwaita-icon-theme,
> -  channel,

I hope they will maintain `firefox-bin` (and `firefox-esr-bin`, if possible) within `nixpkgs`.

`firefox-bin` is a package provided by `nixpkgs` but `nixpkgs-mozilla` and `flake-firefox-nightly` are not part of `nixpkgs`. `nixpkgs` no longer requires `channel` parameter.

I believe (though I am unsure if you or other nixpkgs maintainers share this view) that `nixpkgs` has no obligation to maintain the parameter solely for the benefit of `nixpkgs-mozilla` and `flake-firefox-nightly`. I believe the function defined by `pkgs/applications/networking/browsers/firefox-bin/default.nix` is not a public API.

What's your opinion?
