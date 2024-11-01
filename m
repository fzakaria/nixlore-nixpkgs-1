From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.weather-card: init at 1.5.0
Date: Fri, 01 Nov 2024 11:20:20 +0000
Message-ID: <338239.rc1825714077@nixpkgs.nixlore.dev>
In-Reply-To: <338239.patch.841dd2b1a0d8@nixpkgs.nixlore.dev>
References: <338239@nixpkgs.nixlore.dev> <338239.patch.841dd2b1a0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338239#discussion_r1825714077
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Weather Card with animated icons for Home Assistant Lovelace";
> +    homepage = "https://github.com/bramkragten/weather-card";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ matthiasbeyer ];
> +    platforms = platforms.all;

```suggestion
  meta = {
    description = "Weather Card with animated icons for Home Assistant Lovelace";
    homepage = "https://github.com/bramkragten/weather-card";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ matthiasbeyer ];
    platforms = lib.platforms.all;
```
