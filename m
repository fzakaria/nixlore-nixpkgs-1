From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiqc: init at 1.25.1
Date: Sat, 04 Jan 2025 22:53:16 +0000
Message-ID: <364029.rc1903163989@nixpkgs.nixlore.dev>
In-Reply-To: <364029.patch.5e93e48168aa@nixpkgs.nixlore.dev>
References: <364029@nixpkgs.nixlore.dev> <364029.patch.5e93e48168aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364029#discussion_r1903163989
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +      sha256 = "sha256-N2De/3Z6A3YgitugKrTd0cEeN1J6v1xCovkASjvTF08=";
> +    })
> +    (fetchFromGitHub {
> +      name = "test-data";
> +      owner = "ewels";
> +      repo = "MultiQC_TestData";
> +      rev = "bfecc7365746caba6fd80f20df9cd630db1c6f60";
> +      sha256 = "sha256-HPgPgeWf0K5jCVPcQj5ecsMWZixs3Nw5riwD4M1dr9E=";

Is there a reason not to use https://github.com/MultiQC/test-data ? In m[y PR packaging 1.21](https://github.com/NixOS/nixpkgs/pull/249329/commits/6514df5123732279cb1c4a8cc5cfe13fa3380823), I managed to get it working
