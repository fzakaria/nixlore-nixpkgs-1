From: "richiejp" <richiejp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] redis-dump-go: init at 0.8.2
Date: Tue, 11 Mar 2025 11:16:55 +0000
Message-ID: <385110.rc1989011688@nixpkgs.nixlore.dev>
In-Reply-To: <385110.rc1985856469@nixpkgs.nixlore.dev>
References: <385110@nixpkgs.nixlore.dev> <385110.rc1985856469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385110#discussion_r1989011688
X-GitHub-Login: richiejp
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

There is no version argument for this program. Update script added.
