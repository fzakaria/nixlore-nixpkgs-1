From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] age-plugin-tpm: 0.2.0 -> 0.3.0
Date: Mon, 17 Feb 2025 14:17:19 +0000
Message-ID: <382630.rc1958314718@nixpkgs.nixlore.dev>
In-Reply-To: <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
References: <382630@nixpkgs.nixlore.dev> <382630.patch.b9ae16305487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382630#discussion_r1958314718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/age-plugin-tpm/package.nix b/pkgs/by-name/ag/age-plugin-tpm/package.nix
> @@ -4,24 +4,26 @@
> [...]
>    pname = "age-plugin-tpm";
> -  version = "0.2.0";
> +  version = "0.3.0";
>  
>    src = fetchFromGitHub {
>      owner = "Foxboron";
>      repo = "age-plugin-tpm";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
