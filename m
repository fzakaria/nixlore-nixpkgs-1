From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastqc: init at 0.12.1
Date: Mon, 11 Mar 2024 09:59:31 +0000
Message-ID: <294891.rc1519447832@nixpkgs.nixlore.dev>
In-Reply-To: <294891.rc1519369489@nixpkgs.nixlore.dev>
References: <294891@nixpkgs.nixlore.dev> <294891.rc1519369489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294891#discussion_r1519447832
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastqc/package.nix b/pkgs/by-name/fa/fastqc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    - Providing a quick overview to tell you in which areas there may be problems
> +    - Summary graphs and tables to quickly assess your data
> +    - Export of results to an HTML based permanent report
> +    - Offline operation to allow automated generation of reports without running the interactive application
> +    '';
> +    homepage = "https://www.bioinformatics.babraham.ac.uk/projects/fastqc/";
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];
> +    license = with licenses; [ gpl3Plus asl20 ];

asl20 is for a java library called JHDF5 that comes precompiled with the package. The package zip file includes a txt with the apache license for it. See here:

https://github.com/s-andrews/FastQC/blob/master/LICENSE_JHDF5.txt
