From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm: init at v0.3.1 with rocm support
Date: Thu, 01 Feb 2024 08:10:39 +0000
Message-ID: <283842.rc1473968062@nixpkgs.nixlore.dev>
In-Reply-To: <283842.rc1473519793@nixpkgs.nixlore.dev>
References: <283842@nixpkgs.nixlore.dev> <283842.rc1473519793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283842#discussion_r1473968062
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +  pname = "vllm";
> +  inherit version;
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "vllm-project";
> +    repo = "vllm";
> +    rev = "2832e7b9f92e2d1dd7dfe37951e5837c61d3db20";

Because this is now not v0.2.6.
I'll update it later to the new release.
