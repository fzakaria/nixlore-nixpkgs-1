From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Fri, 10 Nov 2023 22:03:19 +0000
Message-ID: <266526.rc1389966749@nixpkgs.nixlore.dev>
In-Reply-To: <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.patch.5c2dd96da8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1389966749
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/litterbox/package.nix b/pkgs/by-name/li/litterbox/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildFlags = [ "all" ];
> +
> +  meta = with lib; {
> +    homepage = "https://code.causal.agency/june/litterbox";
> +    description = "Simple TLS-only IRC logger";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
Just `licenses.gpl3` is deprecated
