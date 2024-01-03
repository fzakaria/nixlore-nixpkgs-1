From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regripper: init at unstable-2023-07-23
Date: Wed, 03 Jan 2024 13:11:47 +0000
Message-ID: <278373.rc1440437597@nixpkgs.nixlore.dev>
In-Reply-To: <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
References: <278373@nixpkgs.nixlore.dev> <278373.patch.a563b20aad7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278373#discussion_r1440437597
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regripper/package.nix b/pkgs/by-name/re/regripper/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source forensic software used as a Windows Registry data extraction command line";
> +    mainProgram = "regripper";
> +    homepage = "https://github.com/keydet89/RegRipper3.0";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux ++ darwin;

We probably don't need this line - only really needed when there's OS-specific build failure to filter out for.
