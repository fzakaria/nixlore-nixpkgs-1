From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2025.5.2 -> 2025.5.3
Date: Sat, 24 May 2025 00:34:21 +0000
Message-ID: <410354.rc2105549613@nixpkgs.nixlore.dev>
In-Reply-To: <410354.rc2105548315@nixpkgs.nixlore.dev>
References: <410354@nixpkgs.nixlore.dev> <410354.rc2105548315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410354#discussion_r2105549613
X-GitHub-Login: mweinelt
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

https://github.com/home-assistant/core/commit/9fc78ed4e2e44c644af303b2b979aaaf1150719e
