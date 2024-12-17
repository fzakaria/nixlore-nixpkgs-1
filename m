From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.8.3 -> 1.8.4
Date: Tue, 17 Dec 2024 13:21:48 +0000
Message-ID: <365507.rc1888510802@nixpkgs.nixlore.dev>
In-Reply-To: <365507.rc1888390502@nixpkgs.nixlore.dev>
References: <365507@nixpkgs.nixlore.dev> <365507.rc1888390502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365507#discussion_r1888510802
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -11,25 +11,17 @@
> [...]
>    # finalAttrs when 🥺 (buildGoModule does not support them)
>    # https://github.com/NixOS/nixpkgs/issues/273815
> -  version = "1.8.3";
> +  version = "1.8.4";
>    src = fetchFromGitHub {
>      owner = "thomiceli";
>      repo = "opengist";
>      rev = "v${version}";

Sorry, I meant `"https://github.com/thomiceli/opengist/blob/${src.tag}/CHANGELOG.md"`
