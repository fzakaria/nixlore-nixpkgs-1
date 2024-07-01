From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Mon, 01 Jul 2024 03:32:57 +0000
Message-ID: <283317.rc1660411963@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1660411963
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.ensembl.org/info/docs/tools/vep/index.html";
> +    description = "Annotate genetics variants based on genes, transcripts, and protein sequence, as well as regulatory regions";
> +    license = lib.licenses.asl20;
> +    mainProgram = "vep";
> +    maintainers = with lib.maintainers; [ apraga ];

You should add a [`platforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-platforms) attribute.
