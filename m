From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: restore enableSystemd option
Date: Sat, 03 Aug 2024 14:25:04 +0000
Message-ID: <331999.rc1702790180@nixpkgs.nixlore.dev>
In-Reply-To: <331999.patch.130c3144636d@nixpkgs.nixlore.dev>
References: <331999@nixpkgs.nixlore.dev> <331999.patch.130c3144636d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331999#discussion_r1702790180
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -5,6 +5,7 @@
>  , meson
>  , ninja
>  , systemd
> +, enableSystemd ? true

Can you add a note here, just something like "used by Spectrum" or whatever, so it doesn't get yeeted in the next cleanup?
