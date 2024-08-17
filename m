From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indi-full: Indi 3rdparty refactor
Date: Sat, 17 Aug 2024 23:06:30 +0000
Message-ID: <306650.rc1720847744@nixpkgs.nixlore.dev>
In-Reply-To: <306650.rc1720825217@nixpkgs.nixlore.dev>
References: <306650@nixpkgs.nixlore.dev> <306650.rc1720825217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306650#discussion_r1720847744
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/indi-with-drivers/package.nix b/pkgs/by-name/in/indi-with-drivers/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  name = "${pname}-${version}";
> +
> +  paths = [ indilib ] ++ extraDrivers;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postBuild =
> +    if extraDrivers == [ ] then

Indeed, that is nicer, thanks for the suggestion!
