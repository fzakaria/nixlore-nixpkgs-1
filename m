From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-bin, firefox-devedition-bin: remove
Date: Wed, 18 Jun 2025 16:19:14 +0000
Message-ID: <414510.rc2155026351@nixpkgs.nixlore.dev>
In-Reply-To: <414510.rc2155002272@nixpkgs.nixlore.dev>
References: <414510@nixpkgs.nixlore.dev> <414510.rc2155002272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414510#discussion_r2155026351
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

Should we keep compatibility with packages outside of nixpkgs? I hope Mozilla developers maintain packages in nixpkgs.
