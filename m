From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redis-dump-go: init at 0.8.2
Date: Fri, 07 Mar 2025 23:54:34 +0000
Message-ID: <385110.rc1985856469@nixpkgs.nixlore.dev>
In-Reply-To: <385110.patch.5f5283898981@nixpkgs.nixlore.dev>
References: <385110@nixpkgs.nixlore.dev> <385110.patch.5f5283898981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385110#discussion_r1985856469
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis-dump-go/package.nix b/pkgs/by-name/re/redis-dump-go/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "yannh";
> +    repo = "redis-dump-go";
> +    tag = "v${version}";
> +    hash = "sha256-+5iYigtMQvd6D90mpKyMa7ZKm2UDtCG91uFZ7dURBT4=";
> +  };
> +

add nix-update-script, add versionCheckHook if functional
