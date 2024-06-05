From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi4wofi: Init at unstable-2023-08-24
Date: Wed, 05 Jun 2024 23:21:23 +0000
Message-ID: <264511.rc1628553957@nixpkgs.nixlore.dev>
In-Reply-To: <264511.patch.ac16795ebb08@nixpkgs.nixlore.dev>
References: <264511@nixpkgs.nixlore.dev> <264511.patch.ac16795ebb08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264511#discussion_r1628553957
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wifi4wofi/default.nix b/pkgs/applications/misc/wifi4wofi/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A fork of wofi-wifi-menu. A wifi menu for wofi";
> +    homepage = "https://github.com/fearlessgeekmedia/wifi4wofi";
> +    changelog = "https://github.com/fearlessgeekmedia/wifi4wofi/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

please add yourself
