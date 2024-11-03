From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:47:25 +0000
Message-ID: <312995.rc1826897337@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.602605237b42@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.602605237b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897337
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fermi2/package.nix b/pkgs/by-name/fe/fermi2/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp fermi2 $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lh3/fermi2";
> +    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes ";

```suggestion
    description = "Successor of fermi, a whole genome de novo assembler based on the FMD-index for large genomes";
```
