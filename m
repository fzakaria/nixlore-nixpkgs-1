From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marwaita-icons: init at 5.0
Date: Sat, 29 Jun 2024 10:41:04 +0000
Message-ID: <322645.rc1659755654@nixpkgs.nixlore.dev>
In-Reply-To: <322645.rc1658851721@nixpkgs.nixlore.dev>
References: <322645@nixpkgs.nixlore.dev> <322645.rc1658851721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322645#discussion_r1659755654
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marwaita-icons/package.nix b/pkgs/by-name/ma/marwaita-icons/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Icon pack for linux";
> +    homepage = "https://github.com/darkomarko42/Marwaita-Icons";
> +    license = [ lib.licenses.gpl3Only ];

Done.
