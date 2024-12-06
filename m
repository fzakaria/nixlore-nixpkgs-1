From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lima: 1.0.1 -> 1.0.2 and add version test
Date: Fri, 06 Dec 2024 03:11:18 +0000
Message-ID: <361378.rc1872510779@nixpkgs.nixlore.dev>
In-Reply-To: <361378.patch.f28ecbe89ad9@nixpkgs.nixlore.dev>
References: <361378@nixpkgs.nixlore.dev> <361378.patch.f28ecbe89ad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361378#discussion_r1872510779
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/lima/default.nix b/pkgs/applications/virtualization/lima/default.nix
> @@ -1,30 +1,35 @@
> [...]
> +  version = "1.0.2";
>  
>    src = fetchFromGitHub {
>      owner = "lima-vm";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-XYB8Nxbs76xmiiZ7IYfgn+UgUr6CLOalQrl6Ibo+DRc=";
> +    sha256 = "sha256-LNsxMrbEgdosGDDUNvMZq/hpP5azNiIHjKTp0Iw/PC0=";

```suggestion
    hash = "sha256-LNsxMrbEgdosGDDUNvMZq/hpP5azNiIHjKTp0Iw/PC0=";
```
