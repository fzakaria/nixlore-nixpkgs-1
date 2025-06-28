From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typeinc: init at 1.0.1
Date: Sat, 28 Jun 2025 01:57:11 +0000
Message-ID: <418369.rc2173082999@nixpkgs.nixlore.dev>
In-Reply-To: <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
References: <418369@nixpkgs.nixlore.dev> <418369.patch.1e52bfac959e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418369#discussion_r2173082999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typeinc/package.nix b/pkgs/by-name/ty/typeinc/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AnirudhG07";
> +    repo = "Typeinc";
> +    tag = "v${version}";
> +    hash = "sha256-p549vz4PoZgFybu/X/6BZfEnQAeQEA1jZAgqB5nD5UM=";
> +  };
> +
> +  pyproject = true;

This should be below `version`.
