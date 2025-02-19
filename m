From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiothekar: init at 1.0.1
Date: Wed, 19 Feb 2025 14:58:45 +0000
Message-ID: <383327.rc1961842094@nixpkgs.nixlore.dev>
In-Reply-To: <383327.rc1961778548@nixpkgs.nixlore.dev>
References: <383327@nixpkgs.nixlore.dev> <383327.rc1961778548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383327#discussion_r1961842094
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildDotnetModule rec {
> +  pname = "audiothekar";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fxsth";
> +    repo = "audiothekar";
> +    rev = "v${version}";

Done.
