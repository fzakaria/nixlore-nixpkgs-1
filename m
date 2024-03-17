From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-hyprland: init at 0-unstable-2024-07-24; nixos/iio-hyprland: init module
Date: Sun, 17 Mar 2024 12:49:48 +0000
Message-ID: <296607.rc1527500521@nixpkgs.nixlore.dev>
In-Reply-To: <296607.r1941460122@nixpkgs.nixlore.dev>
References: <296607@nixpkgs.nixlore.dev> <296607.r1941460122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296607#discussion_r1527500521
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/hyprland-iio/default.nix b/pkgs/tools/wayland/hyprland-iio/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "0ahy72b66f3c0a0wydbcmn8zbfr335hv9jngw0zxh097z7h9sr2y";
> +  };
> +
> +  buildInputs = [ meson cmake pkg-config dbus ninja ];
> +
> +  meta = with lib; {
> +    description = "Listens to iio-sensor-proxy and automatically changes Hyprland output orientation";
> +    homepage = "https://github.com/short-circuit/iio-hyprland/tree/master";

```suggestion
    homepage = "https://github.com/JeanSchoeller/iio-hyprland";
```
