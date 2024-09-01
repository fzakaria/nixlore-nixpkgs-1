From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.garmin_connect: init at unstable-2024-08-31
Date: Sun, 01 Sep 2024 16:14:47 +0000
Message-ID: <338572.rc1740156039@nixpkgs.nixlore.dev>
In-Reply-To: <338572.rc1740111375@nixpkgs.nixlore.dev>
References: <338572@nixpkgs.nixlore.dev> <338572.rc1740111375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338572#discussion_r1740156039
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  propagatedBuildInputs = [
> +    garminconnect
> +    tzlocal
> +  ];
> +
> +  meta = with lib; {
> +    description = "The Garmin Connect integration allows you to expose data from Garmin Connect to Home Assistant";
> +    homepage = "https://github.com/cyberjunky/home-asstsant-garmin_connect";

Good catch!
