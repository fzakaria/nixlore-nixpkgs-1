From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appvm: unstable-2021-12-20 -> 0.6
Date: Mon, 21 Apr 2025 18:00:13 +0000
Message-ID: <400576.rc2052785137@nixpkgs.nixlore.dev>
In-Reply-To: <400576.rc2052769675@nixpkgs.nixlore.dev>
References: <400576@nixpkgs.nixlore.dev> <400576.rc2052769675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400576#discussion_r2052785137
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appvm/package.nix b/pkgs/by-name/ap/appvm/package.nix
> @@ -22,13 +22,13 @@ let
> [...]
> +  version = "0.6";
>  
>    src = fetchFromGitHub {
>      owner = "jollheef";
>      repo = pname;
> -    rev = "17f17be7846d872e7e26d5cb6759a52ea4113587";
> -    sha256 = "sha256-FL5olOy1KufULyqI2dJeS0OnKzC3LfPWxnia2i4f4yY=";
> +    rev = "v${version}";

Fixed, thanks.
