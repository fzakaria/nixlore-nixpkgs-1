From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.better_thermostat: init at 1.5.0-beta7
Date: Fri, 19 Apr 2024 15:40:20 +0000
Message-ID: <293043.rc1572562592@nixpkgs.nixlore.dev>
In-Reply-To: <293043.patch.4b8fc4abe95c@nixpkgs.nixlore.dev>
References: <293043@nixpkgs.nixlore.dev> <293043.patch.4b8fc4abe95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293043#discussion_r1572562592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-bJURpeBgoxXGR7C9MY/gmNY7OFvBxrJKz2cA61b5hNo=";
> +  };
> +
> +  meta = with lib; {
> +    changelog =
> +      "https://github.com/KartoffelToby/better_thermostat/releases/tag/${version}";
> +    description =
> +      "Smart TRV control integrates room-temp sensors, window/door sensors, weather forecasts, and ambient probes for efficient heating and calibration, enhancing energy savings and comfort.";

```suggestion
      "Smart TRV control integrates room-temp sensors, window/door sensors, weather forecasts, and ambient probes for efficient heating and calibration, enhancing energy savings and comfort";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
