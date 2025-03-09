From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pdf-outline: 0.1.4 -> 0.1.6
Date: Sun, 09 Mar 2025 22:34:27 +0000
Message-ID: <383630.rc1986437113@nixpkgs.nixlore.dev>
In-Reply-To: <383630.patch.2b35c4ddb0ac@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev> <383630.patch.2b35c4ddb0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630#discussion_r1986437113
X-GitHub-Login: nix-julia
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

Now that that original author of package is here i think it's fine to just remove me from maintainers
Thank you for this and mdbook-pdf ❤️
