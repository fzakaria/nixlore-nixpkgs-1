From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: add test to ensure compatibility with dprint CLI
Date: Thu, 02 Jan 2025 13:57:46 +0000
Message-ID: <370188.rc1900903982@nixpkgs.nixlore.dev>
In-Reply-To: <370188.patch.f152975a338b@nixpkgs.nixlore.dev>
References: <370188@nixpkgs.nixlore.dev> <370188.patch.f152975a338b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370188#discussion_r1900903982
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
> @@ -11,6 +15,7 @@ let
>        updateUrl,
>        license ? lib.licenses.mit,
>        maintainers ? [ lib.maintainers.phanirithvij ],
> +      formattedFile,

Setting the default filename with `initConfig.fileExtensions` blocked with nixpkgs-vet, and I agree it might be unstable. So simply added the typical filenames for each plugin.
