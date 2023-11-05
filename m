From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crossplane-cli: init at 1.14.3
Date: Sun, 05 Nov 2023 21:37:06 +0000
Message-ID: <265354.rc1382654105@nixpkgs.nixlore.dev>
In-Reply-To: <265354.rc1382633431@nixpkgs.nixlore.dev>
References: <265354@nixpkgs.nixlore.dev> <265354.rc1382633431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265354#discussion_r1382654105
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossplane-cli/package.nix b/pkgs/by-name/cr/crossplane-cli/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule rec {
> +  pname = "crossplane-cli";
> +  version = "1.14.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crossplane";
> +    repo = "crossplane";
> +    rev = "refs/tags/v${version}";

I have never seen it before. It doesn't seem necessary.
