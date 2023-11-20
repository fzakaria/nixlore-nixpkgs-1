From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various python dependencies for stable-diffusion-webui
Date: Mon, 20 Nov 2023 16:52:53 +0000
Message-ID: <268015.rc1399489124@nixpkgs.nixlore.dev>
In-Reply-To: <268015.rc1396680426@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev> <268015.rc1396680426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015#discussion_r1399489124
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "XPixelGroup";
> +    repo = "BasicSR";
> +    rev = "v${version}";
> +    hash = "sha256-UfwwwF0h0c5oPeGhj0w5Zw2edjPNoQWNG4pKHBwMU2I=";
> +  };

H'm maybe the vendored copy is just older, not sure if they actually patched it: https://gist.github.com/SomeoneSerge/595cf65e6acb86966e01b9f71363d3cd
