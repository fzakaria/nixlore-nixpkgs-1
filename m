From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Wed, 21 Aug 2024 00:58:50 +0000
Message-ID: <328849.rc1724147442@nixpkgs.nixlore.dev>
In-Reply-To: <328849.patch.5a930f96869a@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.patch.5a930f96869a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724147442
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafill/package.nix b/pkgs/by-name/al/alphafill/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [ boost date libcifpp libmcfp libzeep mrc zlib ];
> +
> +  meta = {
> +    homepage = "alphafill.eu";
> +    description = ''
> +      Algorithm based on sequence and structure similarity
> +      that transplants missing compounds to the AlphaFold models
> +    '';

I'm pretty sure this should be one line.
```suggestion
    description = "An algorithm based on sequence and structure similarity that transplants missing compounds to the AlphaFold models";
```
