From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-monitor-config: init at 0-unstable-2023-09-26
Date: Sat, 25 May 2024 06:59:02 +0000
Message-ID: <313993.rc1614399599@nixpkgs.nixlore.dev>
In-Reply-To: <313993.patch.1a86669886c6@nixpkgs.nixlore.dev>
References: <313993@nixpkgs.nixlore.dev> <313993.patch.1a86669886c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313993#discussion_r1614399599
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-monitor-config/package.nix b/pkgs/by-name/gn/gnome-monitor-config/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mv src/gnome-monitor-config $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A program to help manage GNOME monitor configuration";
> +    homepage = "https://github.com/jadahl/gnome-monitor-config";
> +    license = licenses.gpl2Plus;

Please add `mainProgram`.
