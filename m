From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] niri: refactor & cleanup
Date: Tue, 08 Oct 2024 16:29:32 +0000
Message-ID: <347232.rc1792184453@nixpkgs.nixlore.dev>
In-Reply-To: <347232.rc1792103494@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev> <347232.rc1792103494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232#discussion_r1792184453
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -26,10 +29,16 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {
>      owner = "YaLTeR";
>      repo = "niri";
> -    rev = "v${version}";
> +    rev = "refs/tags/v${version}";

> What's the point of this change? Is it documented anywhere that this is "best practice" for nixpkgs?

It's documented as the example reference for tags [here](https://github.com/NixOS/nixpkgs/blob/71a33cc7af3a199871b8f04e5f1e991e9ca11267/doc/build-helpers/fetchers.chapter.md?plain=1#L756)

> As far as i know, this is always exactly equivalent

https://github.com/NixOS/nixpkgs/issues/162454
