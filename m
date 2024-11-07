From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: add mqtt-exporter
Date: Thu, 07 Nov 2024 09:15:01 +0000
Message-ID: <289395.rc1832323628@nixpkgs.nixlore.dev>
In-Reply-To: <289395.rc1831322179@nixpkgs.nixlore.dev>
References: <289395@nixpkgs.nixlore.dev> <289395.rc1831322179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289395#discussion_r1832323628
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-DjvFm6Om2+iU6/UuLsv/vkssjIB3ZR6Ayz0lfW1Izd4=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    paho-mqtt_2
> +    prometheus-client
> +    setuptools

Yeah, `nativeBuildInputs` is sufficient for mqtt-exporter. Good catch, thanks!
