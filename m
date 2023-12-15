From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] decent-sampler: init at 1.9.4
Date: Fri, 15 Dec 2023 12:29:42 +0000
Message-ID: <273059.rc1427923487@nixpkgs.nixlore.dev>
In-Reply-To: <273059.r1783834502@nixpkgs.nixlore.dev>
References: <273059@nixpkgs.nixlore.dev> <273059.r1783834502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273059#discussion_r1427923487
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +        Decent Sampler is an audio sample player.
> +        Allowing you to play sample libraries in the DecentSampler format
> +        (files with extensions: dspreset and dslibrary).
> +        It claims to be free but we currently cannot find any license
> +        that it is released under.
> +    '';
> +    homepage = "https://www.decentsamples.com/product/decent-sampler-plugin/";
> +    license = licenses.unlicense;

```suggestion
    license = licenses.unfree;
```
no license means it's unfree
