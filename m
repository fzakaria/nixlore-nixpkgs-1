From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 12:33:55 +0000
Message-ID: <413216.rc2121017024@nixpkgs.nixlore.dev>
In-Reply-To: <413216.patch.3ab768c72997@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev> <413216.patch.3ab768c72997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216#discussion_r2121017024
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openalSoft/package.nix b/pkgs/by-name/op/openalSoft/package.nix
> @@ -18,13 +18,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "kcat";
>      repo = "openal-soft";
> -    rev = version;
> -    sha256 = "sha256-ECrIkxMACPsWehtJWwTmoYj6hGcsdxwVuTiQywG36Y8=";
> +    tag = version;
> +    sha256 = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";

```suggestion
    hash = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";
```
