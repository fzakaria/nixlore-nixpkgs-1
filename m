From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.powerfox: init at 1.1.0
Date: Sun, 05 Jan 2025 19:14:40 +0000
Message-ID: <371207.rc1903324820@nixpkgs.nixlore.dev>
In-Reply-To: <371207.patch.2b7caa4b3b1d@nixpkgs.nixlore.dev>
References: <371207@nixpkgs.nixlore.dev> <371207.patch.2b7caa4b3b1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371207#discussion_r1903324820
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -1720,8 +1720,7 @@
>        ];
>      "flick_electric" =
>        ps: with ps; [
> -        pyflick
> -      ];
> +      ]; # missing inputs: PyFlick

You are regressing this again. Please rebase and rerun.
