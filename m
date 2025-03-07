From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekstd: init at 0.2.2
Date: Fri, 07 Mar 2025 01:25:29 +0000
Message-ID: <387636.rc1984267650@nixpkgs.nixlore.dev>
In-Reply-To: <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev> <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636#discussion_r1984267650
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-Blyp5GpnytB3S4k6lp2fAwXueaUtXqPW+WLEmFNPZc0=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-bbl0zHxd2HYkctX029mtxDciC2tnPVTlHxYyetmtuw0=";
> +  stripAllList = [ "bin" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
