From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ncpamixer: 1.3.7 -> 1.3.9
Date: Mon, 24 Feb 2025 03:23:32 +0000
Message-ID: <384644.rc1967005021@nixpkgs.nixlore.dev>
In-Reply-To: <384644.patch.f9ba96caa436@nixpkgs.nixlore.dev>
References: <384644@nixpkgs.nixlore.dev> <384644.patch.f9ba96caa436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384644#discussion_r1967005021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncpamixer/package.nix b/pkgs/by-name/nc/ncpamixer/package.nix
> @@ -12,13 +12,13 @@
> [...]
> +  version = "1.3.9";
>  
>    src = fetchFromGitHub {
>      owner = "fulhax";
>      repo = "ncpamixer";
>      rev = version;
> -    sha256 = "sha256-GJ2zSIxSnL53nFZ2aeGlVI7i4APt+aALVEhNP5RkpMc=";
> +    sha256 = "sha256-uafjAaXtn97NNmRPxeHmbAaMeHIR/nrQKsTqDX5NRGU=";

```suggestion
    hash = "sha256-uafjAaXtn97NNmRPxeHmbAaMeHIR/nrQKsTqDX5NRGU=";
```
