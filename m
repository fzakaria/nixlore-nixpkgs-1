From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Wed, 18 Jun 2025 16:52:03 +0000
Message-ID: <414510.rc2155088825@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2155002272@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2155002272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2155088825
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
> @@ -14,7 +14,6 @@
>    pciutils,
>    pipewire,
>    adwaita-icon-theme,
> -  channel,

What do you mean? Are you suggesting Mozilla developers should provide `firefox-beta-bin` and `firefox-devedition-bin` within nixpkgs? Didn’t you explain above why you think these don’t belong in nixpkgs? Keeping them outside nixpkgs seems to be the only realistic option.
