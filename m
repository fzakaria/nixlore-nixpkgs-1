From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pdf-outline: 0.1.4 -> 0.1.6
Date: Tue, 11 Mar 2025 08:20:08 +0000
Message-ID: <383630.rc1988662319@nixpkgs.nixlore.dev>
In-Reply-To: <383630.patch.2b35c4ddb0ac@nixpkgs.nixlore.dev>
References: <383630@nixpkgs.nixlore.dev> <383630.patch.2b35c4ddb0ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383630#discussion_r1988662319
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-pdf-outline/package.nix b/pkgs/by-name/md/mdbook-pdf-outline/package.nix
> @@ -26,7 +26,7 @@ python3Packages.buildPythonApplication rec {
>    meta = with lib; {
>      homepage = "https://github.com/HollowMan6/mdbook-pdf";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ nix-julia ];
> +    maintainers = with maintainers; [ hollowman6 ];

Non-blocking:

I prefer splitting maintainer changes into its own commit for clarity, as such changes are related to the merge-bot permissions.
