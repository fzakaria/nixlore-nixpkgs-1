From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filterpath: init at 1.0.1
Date: Fri, 17 May 2024 16:53:33 +0000
Message-ID: <311898.rc1605316814@nixpkgs.nixlore.dev>
In-Reply-To: <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
References: <311898@nixpkgs.nixlore.dev> <311898.patch.e37e42f5b645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311898#discussion_r1605316814
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/Sigmanificient/filterpath";
> +    description = "Retrieve a valid path from a messy piped line.";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    mainProgram = "filterpath";

`stdenv` doesn't set default platforms, so you have to set one by yourself, otherwise it will display misleading information on nixos-search.
