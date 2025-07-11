From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 12:03:35 +0000
Message-ID: <392292.rc2200546066@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191819382@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191819382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200546066
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -1,115 +1,178 @@
> [...]
>  
>    meta = with lib; {
> -    description = "CLI client for ExpressVPN";
> +    description = "ExpressVPN client application";
>      homepage = "https://www.expressvpn.com";
>      license = licenses.unfree;
> -    platforms = [ "x86_64-linux" ];
> -    maintainers = with maintainers; [ yureien ];

Noted. Will fix in the next commit.
