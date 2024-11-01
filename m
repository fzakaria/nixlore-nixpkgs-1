From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.weather-card: init at 1.5.0
Date: Fri, 01 Nov 2024 11:20:40 +0000
Message-ID: <338239.rc1825714356@nixpkgs.nixlore.dev>
In-Reply-To: <338239.patch.841dd2b1a0d8@nixpkgs.nixlore.dev>
References: <338239@nixpkgs.nixlore.dev> <338239.patch.841dd2b1a0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338239#discussion_r1825714356
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "bramkragten";
> +    repo = "weather-card";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-pod5cayaHP+4vgdBgBRMQ7szkyz9HLaKVJWQX36XdTY=";
> +  };
> +

```suggestion
  dontBuild = true;
```
