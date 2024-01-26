From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijinja init at 1.0.12
Date: Fri, 26 Jan 2024 01:39:27 +0000
Message-ID: <283478.rc1467145125@nixpkgs.nixlore.dev>
In-Reply-To: <283478.patch.837e599dfa28@nixpkgs.nixlore.dev>
References: <283478@nixpkgs.nixlore.dev> <283478.patch.837e599dfa28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283478#discussion_r1467145125
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # https://github.com/mitsuhiko/minijinja/issues/402
> +  doCheck = false;
> +
> +  cargoBuildFlags = "--bin minijinja-cli";
> +
> +  meta = with lib; {
> +    description = "Command Line Utility to render MiniJinja/Jinja2 templates";
> +    homepage = "https://github.com/mitsuhiko/minijinja";

`changelog = "https://github.com/mitsuhiko/minijinja/blob/${version}/CHANGELOG.md"`
