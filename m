From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acr-cli: init at 0.14
Date: Wed, 27 Nov 2024 12:08:39 +0000
Message-ID: <359508.rc1860548318@nixpkgs.nixlore.dev>
In-Reply-To: <359508.patch.2432cb68e4a8@nixpkgs.nixlore.dev>
References: <359508@nixpkgs.nixlore.dev> <359508.patch.2432cb68e4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359508#discussion_r1860548318
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acr-cli/package.nix b/pkgs/by-name/ac/acr-cli/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGoModule rec {
> +  pname = "acr-cli";
> +  version = "0.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "acr-cli";
> +    rev = "v${version}";

`refs/tags/v${version}` is safer
