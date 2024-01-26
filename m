From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 03:45:39 +0000
Message-ID: <283701.rc1467197347@nixpkgs.nixlore.dev>
In-Reply-To: <283701.rc1466001980@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.rc1466001980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467197347
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnium/default.nix b/pkgs/development/web/insomnium/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  appname = "Insomnium";
> +  name = "${appname}.Core-${version}";
> +  meta = with lib; {
> +    description =
> +      "Fast local API testing tool that is privacy-focused and 100% local";
> +    homepage = "https://github.com/ArchGPT/insomnium";
> +    license = licenses.mit;
> +    maintainers = [ "nephalemsec" ];

Didn't know such a thing existed, I don't really mind who's name is there as long as the package is available for people to use.
