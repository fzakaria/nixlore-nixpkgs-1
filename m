From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homeassistant-satellite: init at 2.3.0
Date: Thu, 19 Oct 2023 10:12:27 +0000
Message-ID: <261931.rc1365258350@nixpkgs.nixlore.dev>
In-Reply-To: <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
References: <261931@nixpkgs.nixlore.dev> <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261931#discussion_r1365258350
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homeassistant-satellite.nix b/nixos/modules/services/home-automation/homeassistant-satellite.nix
> @@ -0,0 +1,149 @@
> [...]
> +      apply = toString;
> +    };
> +
> +    tokenFile = mkOption {
> +      type = path;
> +      example = "/run/keys/hass-token";
> +      description = mdDoc ''
> +        Path to a file containing a Long-lived access token for your Home Assistant instance.

```suggestion
        Path to a file containing a long-lived access token for your Home Assistant instance.
```
