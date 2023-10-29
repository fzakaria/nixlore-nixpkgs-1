From: "jl178" <jl178@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Sun, 29 Oct 2023 17:28:32 +0000
Message-ID: <264166.rc1375478666@nixpkgs.nixlore.dev>
In-Reply-To: <264166.rc1375467865@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.rc1375467865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375478666
X-GitHub-Login: jl178
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airlift/default.nix b/pkgs/development/python-modules/airlift/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    pyyaml
> +    hiyapyco
> +    jinja2
> +    dotmap
> +    requests
> +    kubernetes-helm
> +    kind
> +    docker

If those packages are needed for the CLI to function properly, where should I put them? They are not python specific packages, but the CLI calls on those binaries (ex, it will run `helm install` or `docker ps`)
