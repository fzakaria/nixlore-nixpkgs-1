From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 22:45:00 +0000
Message-ID: <326372.rc1674793973@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1674709523@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1674709523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674793973
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Converts numerous document formats into PDF files";
> +    homepage = "https://gotenberg.dev";
> +    repository = "https://github.com/gotenberg/gotenberg";

It's a *proposed* attribute but it's been [bikeshedded to hell and back](https://github.com/NixOS/nixpkgs/issues/293838)
