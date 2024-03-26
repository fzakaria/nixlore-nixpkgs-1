From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Tue, 26 Mar 2024 22:28:33 +0000
Message-ID: <283317.rc1540189828@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1540189828
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    mkdir -p $out/${perl.libPrefix}/${perl.version}/
> +    cp -r modules/Bio  $out/${perl.libPrefix}/${perl.version}/
> +    '';
> +
> +    meta = with lib; {
> +      homepage = "https://www.ensembl.org/info/docs/tools/vep/index.html";
> +      description = "Annotate genetics variants based on genes, transcripts, and protein sequence, as well as regulatory regions";
> +      license = lib.licenses.asl20 ;

```suggestion
      license = lib.licenses.asl20;
```
