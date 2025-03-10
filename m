From: "HollowMan6" <HollowMan6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pdf-outline: 0.1.4 -> 0.1.6
Date: Mon, 10 Mar 2025 14:02:51 +0000
Message-ID: <383630.rc1987352830@nixpkgs.nixlore.dev>
In-Reply-To: <383630.rc1986437113@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev> <383630.rc1986437113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630#discussion_r1987352830
X-GitHub-Login: HollowMan6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pdf-outline/package.nix b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
> @@ -26,7 +26,10 @@ python3Packages.buildPythonApplication rec {
>    meta = with lib; {
>      homepage = "https://github.com/HollowMan6/mdbook-pdf";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ nix-julia ];
> +    maintainers = with maintainers; [
> +      nix-julia
> +      hollowman6
> +    ];

Thank you for bringing mdbook-pdf-outline to nix in the first place, too!
