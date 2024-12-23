From: "13621" <13621@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soarca: init at 1.1.0-beta-1-unstable-2024-12-19
Date: Mon, 23 Dec 2024 20:40:53 +0000
Message-ID: <367485.rc1896107797@nixpkgs.nixlore.dev>
In-Reply-To: <367485.rc1896002190@nixpkgs.nixlore.dev>
References: <367485@nixpkgs.nixlore.dev> <367485.rc1896002190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367485#discussion_r1896107797
X-GitHub-Login: 13621
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soarca/package.nix b/pkgs/by-name/so/soarca/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  go-swag,
> +  nixosTests,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {
> +  pname = "soarca";
> +  version = "1.1.0-beta-1-unstable-2024-12-19";

I tried to package the latest available version (with some bugfixes), which strictly speaking isn't the tag `1.1.0-beta-1`, but a newer, untagged version. I followed [the versioning guide](https://github.com/NixOS/nixpkgs/blob/38bbe73f0d0a9af38bd21a915398689560ef0a9f/pkgs/README.md#versioning) as closely as possible, but let me know and I'll change it. This is my second ever contribution to Nixpkgs :)
