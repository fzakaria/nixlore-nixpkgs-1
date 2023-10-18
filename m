From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] presenterm: init at 0.2.0
Date: Wed, 18 Oct 2023 21:19:22 +0000
Message-ID: <261909.rc1364552931@nixpkgs.nixlore.dev>
In-Reply-To: <261909.rc1364527290@nixpkgs.nixlore.dev>
References: <261909@nixpkgs.nixlore.dev> <261909.rc1364527290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261909#discussion_r1364552931
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoHash = "sha256-JLPJLhWN/yXpPIHa+FJ2aQ/GDUFKtZ7t+/8rvR8WNKM=";
> +
> +  meta = with lib; {
> +    description = "A terminal based slideshow tool.";
> +    homepage = "https://github.com/mfontanini/presenterm";
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ mikaelfangel ];
> +    mainProgram = pname;

this is bad practice, they are semantically different things, same w repo vs pname.
