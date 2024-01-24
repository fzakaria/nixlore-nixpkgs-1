From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minijinja init at 1.0.12
Date: Wed, 24 Jan 2024 13:22:13 +0000
Message-ID: <283478.rc1464906572@nixpkgs.nixlore.dev>
In-Reply-To: <283478.patch.837e599dfa28@nixpkgs.nixlore.dev>
References: <283478@nixpkgs.nixlore.dev> <283478.patch.837e599dfa28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283478#discussion_r1464906572
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mitsuhiko";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-v5YTPcUiCUQvTURqgKepdOjKZ5rFLr+mF7X+s5GvxdM=";
> +  };
> +
> +  cargoSha256 = "sha256-OhfrlT2DZU3ahH9PKqpEK8f34J2E6zNUai3hYBPg7v4=";

```suggestion
  cargoHash = "sha256-OhfrlT2DZU3ahH9PKqpEK8f34J2E6zNUai3hYBPg7v4=";
```
