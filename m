From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Insomnium: 0.2.3-a init.
Date: Fri, 26 Jan 2024 09:31:14 +0000
Message-ID: <283701.rc1467412567@nixpkgs.nixlore.dev>
In-Reply-To: <283701.rc1466001980@nixpkgs.nixlore.dev>
References: <283701@nixpkgs.nixlore.dev> <283701.rc1466001980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283701#discussion_r1467412567
X-GitHub-Login: wegank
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

It would be great if you could also keep this package up to date, when a new version is available upstream, though.
