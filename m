From: "croots" <croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Wed, 04 Jun 2025 16:31:34 +0000
Message-ID: <397587.rc2127009221@nixpkgs.nixlore.dev>
In-Reply-To: <397587.rc2068587273@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.rc2068587273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2127009221
X-GitHub-Login: croots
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

Per barricklab/breseq#398 this should be gpl2+
