From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Mon, 21 Apr 2025 20:35:56 +0000
Message-ID: <388855.rc2052967235@nixpkgs.nixlore.dev>
In-Reply-To: <388855.rc2051194468@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.rc2051194468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2052967235
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,84 @@
> [...]
>    ];
>  
> -  meta = with lib; {
> +  meta = {
>      description = "Tool that aims at generating automatically execution trace from HPC programs";
> -    license = licenses.cecill-b;
> -    maintainers = [ ];
> +    homepage = "https://eztrace.gitlab.io/eztrace/index.html";

Thnx, missed this. Done
