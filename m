From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 13.0v -> 13.0w
Date: Sat, 28 Dec 2024 23:40:59 +0000
Message-ID: <367624.rc1899036419@nixpkgs.nixlore.dev>
In-Reply-To: <367624.patch.6c707bfe4e24@nixpkgs.nixlore.dev>
References: <367624@nixpkgs.nixlore.dev> <367624.patch.6c707bfe4e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367624#discussion_r1899036419
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
> @@ -2,35 +2,46 @@
> [...]
>    pname = "hyperrogue";
> -  version = "13.0v";
> +  version = "13.0w";
>  
>    src = fetchFromGitHub {
>      owner = "zenorogue";
>      repo = "hyperrogue";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
