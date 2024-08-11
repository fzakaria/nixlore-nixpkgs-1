From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pixelorama: 0.11.4 -> 1.0.1
Date: Sun, 11 Aug 2024 16:38:52 +0000
Message-ID: <330914.rc1713020389@nixpkgs.nixlore.dev>
In-Reply-To: <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
References: <330914@nixpkgs.nixlore.dev> <330914.patch.9a8324dc235a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330914#discussion_r1713020389
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixelorama/package.nix b/pkgs/by-name/pi/pixelorama/package.nix
> @@ -1,64 +1,73 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Orama-Interactive";
>      repo = "Pixelorama";
>      rev = "v${finalAttrs.version}";
> -    sha256 = "sha256-VEQjZ9kDqXz1hoT4PrsBtzoi1TYWyN+YcPMyf9qJMRE=";
> +    hash = "sha256-lfim5ZiykOhI1kgsu0ni2frUVHPRIPJdrGx6TuUQcSY=";
> +    fetchSubmodules = true;

```suggestion
```
Would be good to avoid this. If some dependency is missing, would be ideal to use a Nix package for it.
