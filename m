From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k5prog: init at unstable-2023-12-29
Date: Tue, 29 Oct 2024 12:31:49 +0000
Message-ID: <288751.rc1820707302@nixpkgs.nixlore.dev>
In-Reply-To: <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
References: <288751@nixpkgs.nixlore.dev> <288751.patch.1d1fffe54aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288751#discussion_r1820707302
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k5/k5prog/package.nix b/pkgs/by-name/k5/k5prog/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sq5bpf";
> +    repo = "k5prog";
> +    rev = "241ab18b61f6d8933fecf60643fe94322fbf4198";
> +    hash = "sha256-uzhTYCpNjm/I+qlHUF6t9+hGjAvXFlzUM34SAxX5OjE=";
> +  };
> +
> +  installPhase = ''

Should include runHook preInstall / postInstall
