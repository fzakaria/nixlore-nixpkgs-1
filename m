From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Wed, 30 Apr 2025 12:41:49 +0000
Message-ID: <397587.rc2068587273@nixpkgs.nixlore.dev>
In-Reply-To: <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2068587273
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  meta = {
> +    description = "Computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data";
> +    mainProgram = "breseq";
> +    homepage = "https://github.com/barricklab/breseq";
> +    license = with lib.licenses; [
> +      gpl2
> +      gpl3
> +    ];

I've taken a look at the repo, there is indeed 2 distinct license, not sure how to handle it since we usually use `gpl[2/3]Plus`, I asked some people their opinion on it
