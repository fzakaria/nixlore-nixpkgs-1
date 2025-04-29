From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] breseq: init at 0.39.0
Date: Tue, 29 Apr 2025 04:14:52 +0000
Message-ID: <397587.rc2065404980@nixpkgs.nixlore.dev>
In-Reply-To: <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
References: <397587@nixpkgs.nixlore.dev> <397587.patch.cadbfc35a563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397587#discussion_r2065404980
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +  passthru.tests = {
> +    breseq_works = callPackage ./tests/breseq.nix { };
> +    gdtools_works = callPackage ./tests/gdtools.nix { };
> +  };
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "A computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data";

```suggestion
    description = "Computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data";
```
