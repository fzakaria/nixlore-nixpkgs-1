From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Tue, 08 Jul 2025 07:40:40 +0000
Message-ID: <422796.rc2191731941@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2191731941
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "lean-explore";
> +    rev = "v${version}";
> +    hash = "sha256-tXKfl9Itkr21pRsBkAXt40vSrOYOFNvL+O+dhOjxrSQ=";
> +  };
> +
> +  build-system = with python3.pkgs; [
> +    setuptools
> +    wheel

I think `wheel` could be removed here. Can you confirm ?
