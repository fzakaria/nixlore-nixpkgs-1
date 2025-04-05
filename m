From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: 2025.03.01 -> 2025.04.01
Date: Sat, 05 Apr 2025 16:20:05 +0000
Message-ID: <396290.rc2029910348@nixpkgs.nixlore.dev>
In-Reply-To: <396290.patch.8d14f28477bf@nixpkgs.nixlore.dev>
References: <396290@nixpkgs.nixlore.dev> <396290.patch.8d14f28477bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396290#discussion_r2029910348
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
> @@ -20,13 +20,13 @@
> [...]
>    pname = "noto-fonts${suffix}";
> -  version = "2025.03.01";
> +  version = "2025.04.01";
>  
>    src = fetchFromGitHub {
>      owner = "notofonts";
>      repo = "notofonts.github.io";
>      rev = "noto-monthly-release-${version}";

```suggestion
    tag = "noto-monthly-release-${version}";
```
