From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metadata: Update ffmpeg-next dependency
Date: Thu, 07 Nov 2024 02:32:09 +0000
Message-ID: <354121.rc1831968542@nixpkgs.nixlore.dev>
In-Reply-To: <354121.patch.b45392ecb998@nixpkgs.nixlore.dev>
References: <354121@nixpkgs.nixlore.dev> <354121.patch.b45392ecb998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354121#discussion_r1831968542
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
> @@ -11,14 +11,17 @@ rustPlatform.buildRustPackage rec {
> [...]
>    src = fetchFromGitHub {
> -    owner = "zmwangx";
> +    # owner = "zmwangz";
> +    owner = "myclevorname";
>      repo = "metadata";
> -    rev = "v${version}";
> -    hash = "sha256-OFWdCV9Msy/mNaSubqoJi4tBiFqL7RuWWQluSnKe4fU=";
> +    rev = "a1bc9f53d9aa0aeb17cbb530a1da1de4fdf85328";

Don't switch the source to another fork. The correct way would be adding https://patch-diff.githubusercontent.com/raw/zmwangx/metadata/pull/11.patch (upload here, instead of fetchpatch, because PRs may be force pushed so they are not stable) to `cargoPatches`
