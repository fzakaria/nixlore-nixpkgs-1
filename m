From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 10:05:51 +0000
Message-ID: <294891.rc1519458319@nixpkgs.nixlore.dev>
In-Reply-To: <294891.rc1519342043@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.rc1519342043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1519458319
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "0.12.1";
> +
> +  src = fetchzip {
> +    url = "https://www.bioinformatics.babraham.ac.uk/projects/fastqc/fastqc_v${version}.zip";
> +    hash = "sha256-TenRG2x8ivJ2HM2ZpLaJShp0yI0Qc6K5lW5/NJFAa1I";
> +  };
> +
> +  phases = [ "installPhase" "fixupPhase" ];

Ok, thanks! I will add the dontBuild statement and test it.
