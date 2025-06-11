From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] home-assistant: 2025.5.3 -> 2025.6.0
Date: Wed, 11 Jun 2025 22:16:18 +0000
Message-ID: <415930.rc2141201456@nixpkgs.nixlore.dev>
In-Reply-To: <415930.rc2140969727@nixpkgs.nixlore.dev>
References: <415930@nixpkgs.nixlore.dev> <415930.rc2140969727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415930#discussion_r2141201456
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -4320,6 +4332,9 @@
>        ps: with ps; [
>          home-assistant-frontend
>        ];
> +    "paperless_ngx" =
> +      ps: with ps; [
> +      ]; # missing inputs: pypaperless

Would have, if it had caused issues.
