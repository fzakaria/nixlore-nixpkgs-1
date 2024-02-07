From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] govee2mqtt: init at 2024.01.21-088d4ca8, nixos/govee2mqtt: init
Date: Wed, 07 Feb 2024 01:22:34 +0000
Message-ID: <285298.rc1480770001@nixpkgs.nixlore.dev>
In-Reply-To: <285298.patch.486222545b31@nixpkgs.nixlore.dev>
References: <285298@nixpkgs.nixlore.dev> <285298.patch.486222545b31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285298#discussion_r1480770001
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/govee2mqtt/package.nix b/pkgs/by-name/go/govee2mqtt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    mkdir -p $out/share/govee2mqtt/
> +    cp -r assets $out/share/govee2mqtt/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Govee2MQTT: Connect Govee lights and devices to Home Assistant";
> +    homepage = "https://github.com/wez/govee2mqtt";
> +    changelog = "https://github.com/wez/govee2mqtt/blob/main/addon/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/wez/govee2mqtt/blob/${src.rev}/addon/CHANGELOG.md";
```
