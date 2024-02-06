From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] govee2mqtt: init at 2024.01.21-088d4ca8, nixos/govee2mqtt: init
Date: Tue, 06 Feb 2024 23:50:47 +0000
Message-ID: <285298.rc1480675433@nixpkgs.nixlore.dev>
In-Reply-To: <285298.patch.486222545b31@nixpkgs.nixlore.dev>
References: <285298@nixpkgs.nixlore.dev> <285298.patch.486222545b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285298#discussion_r1480675433
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/govee2mqtt/package.nix b/pkgs/by-name/go/govee2mqtt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/share/govee2mqtt/
> +    cp -r assets $out/share/govee2mqtt/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Govee2MQTT: Connect Govee lights and devices to Home Assistant";

```suggestion
    description = "Connect Govee lights and devices to Home Assistant";
```
