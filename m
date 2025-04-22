From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm-nm: declare all unix platforms as officially supported
Date: Tue, 22 Apr 2025 19:16:04 +0000
Message-ID: <400881.rc2054715331@nixpkgs.nixlore.dev>
In-Reply-To: <400881.rc2054494739@nixpkgs.nixlore.dev>
References: <400881@nixpkgs.nixlore.dev> <400881.rc2054494739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400881#discussion_r2054715331
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slurm-nm/package.nix b/pkgs/by-name/sl/slurm-nm/package.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
>      description = "Generic network load monitor";
>      homepage = "https://github.com/mattthias/slurm";
>      license = licenses.gpl2Plus;
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];

@Aleksanaa I'm not the initall author of the package so i dont know why it only had contained "x86_64-linux" so thats why i did only add the arch i needed ... and the one i could test :D 

but I sure can apply yours if thats what blocks the merge ;)
