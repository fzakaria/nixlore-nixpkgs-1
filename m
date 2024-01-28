From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yggdrasil: 0.5.4 -> 0.5.5
Date: Sun, 28 Jan 2024 12:44:58 +0000
Message-ID: <284434.rc1468848729@nixpkgs.nixlore.dev>
In-Reply-To: <284434.patch.6ac322baa39e@nixpkgs.nixlore.dev>
References: <284434@nixpkgs.nixlore.dev> <284434.patch.6ac322baa39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284434#discussion_r1468848729
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "0.5.5";
>  
>    src = fetchFromGitHub {
>      owner = "yggdrasil-network";
>      repo = "yggdrasil-go";
>      rev = "v${version}";
> -    sha256 = "sha256-or+XTt8V/1BuLSJ53w1aKqJfx3Pka6VmC4TpvpP83+0=";
> +    sha256 = "sha256-ZInSgHjur2C+G6h/VcYtlCt0YLWwMIrz84UkDBbR73s=";

```suggestion
    hash = "sha256-ZInSgHjur2C+G6h/VcYtlCt0YLWwMIrz84UkDBbR73s=";
```
