From: "asamonik" <asamonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expresslrs-configurator: init at 1.7.11
Date: Tue, 19 Nov 2024 09:04:33 +0000
Message-ID: <337022.rc1847939332@nixpkgs.nixlore.dev>
In-Reply-To: <337022.rc1847898857@nixpkgs.nixlore.dev>
References: <337022@nixpkgs.nixlore.dev> <337022.rc1847898857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337022#discussion_r1847939332
X-GitHub-Login: asamonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/expresslrs-configurator/default.nix b/pkgs/applications/science/robotics/expresslrs-configurator/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    makeWrapper '${electron}/bin/electron' "$out/bin/expresslrs-configurator" \
> +     --add-flags "$out/share/expresslrs-configurator/app.asar" \
> +     --add-flags "--enable-logging --log-file=/tmp/electron-log.txt" \
> +     --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "ExpressLRS Configurator is a cross-platform build & configuration tool for the ExpressLRS - open source RC link for RC applications.";

resolved, thank you!
