From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: init at 1.9.4
Date: Thu, 21 Dec 2023 04:59:57 +0000
Message-ID: <275535.rc1433502643@nixpkgs.nixlore.dev>
In-Reply-To: <275535.rc1433495846@nixpkgs.nixlore.dev>
References: <275535@nixpkgs.nixlore.dev> <275535.rc1433495846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275535#discussion_r1433502643
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +        Decent Sampler is an audio sample player.
> +        Allowing you to play sample libraries in the DecentSampler format
> +        (files with extensions: dspreset and dslibrary).
> +    '';
> +    mainProgram = "decent-sampler";
> +    homepage = "https://www.decentsamples.com/product/decent-sampler-plugin/";
> +    # It claims to be free but we currently cannot find any license
> +    # that it is released under.

yes, you are probably right but even so both gratis and libre require a legal license so that it is clear which one you mean.
