From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2025.5.2 -> 2025.5.3
Date: Sat, 24 May 2025 00:36:48 +0000
Message-ID: <410354.rc2105552660@nixpkgs.nixlore.dev>
In-Reply-To: <410354.rc2105548315@nixpkgs.nixlore.dev>
References: <410354@nixpkgs.nixlore.dev> <410354.rc2105548315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410354#discussion_r2105552660
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -4087,7 +4087,19 @@
>        ];
>      "onedrive" =
>        ps: with ps; [
> +        aiohasupervisor
> +        cronsim
> +        ha-ffmpeg
> +        hass-nabucasa

Really https://github.com/home-assistant/core/pull/145301 which just sounds like "no clue why this happen but this weird trick might solve it"
