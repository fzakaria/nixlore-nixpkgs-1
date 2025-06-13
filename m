From: "PucklaJ" <PucklaJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eruption: init module at 0.3.5-unstable-2023-12-19
Date: Fri, 13 Jun 2025 21:03:11 +0000
Message-ID: <407887.rc2146089626@nixpkgs.nixlore.dev>
In-Reply-To: <407887.rc2142127278@nixpkgs.nixlore.dev>
References: <407887@nixpkgs.nixlore.dev> <407887.rc2142127278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407887#discussion_r2146089626
X-GitHub-Login: PucklaJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/eruption/package.nix b/pkgs/by-name/er/eruption/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +    cp -r support/profiles/* $out/var/lib/eruption/profiles/
> +
> +    sed $out/share/applications/eruption-gui-gtk3.desktop -i -e "{s#/usr/bin#$out/bin#; s#keyboard-brightness-symbolic#$out/usr/share/icons/hicolor/64x64/apps/eruption-gui.png#}"
> +  '';
> +
> +  meta = {
> +    description = "Realtime RGB LED Driver for Linux";
> +    license = lib.licenses.gpl3;

Okay. I guess I don't understand what the difference between GPL3 and GPL3+ is. If there even is one. I will update the line.
