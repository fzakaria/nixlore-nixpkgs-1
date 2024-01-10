From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Wed, 10 Jan 2024 17:44:19 +0000
Message-ID: <264706.rc1447724870@nixpkgs.nixlore.dev>
In-Reply-To: <264706.patch.e089fddcabef@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.patch.e089fddcabef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1447724870
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/par2cmdline-turbo/package.nix b/pkgs/by-name/pa/par2cmdline-turbo/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "animetosho";
> +    repo = "par2cmdline-turbo";
> +    rev = "v${version}";
> +    hash = "sha256-+p6EeWn+tgZFRWSK4feQ4TIXJP+2iIcu9Ng0T6JNRCE=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +

```suggestion

enableParallelBuilding = true;

```
