From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] atar: init at 0.1.25
Date: Sun, 29 Jun 2025 14:48:34 +0000
Message-ID: <420955.rc2173784783@nixpkgs.nixlore.dev>
In-Reply-To: <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
References: <420955@nixpkgs.nixlore.dev> <420955.patch.f1f5aea77499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420955#discussion_r2173784783
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atar/package.nix b/pkgs/by-name/at/atar/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "atar";
> +    rev = "v${version}";
> +    sha256 = "sha256-7lthmxjrkLasYcL4aUBlKiDgzbppbWKHdkbNI3GZygk=";
> +  };
> +
> +  cargoHash = "sha256-HUrGfpZl6vUkp0m8LrMajU5IlyI1gVbXfLp0Xe9WQ7k=";
> +
> +  nativeBuildInputs = [ installShellFiles ];

What's the point of adding it? It doesn't bring in any automatic hooks, only functions for installing manpages and shell completions (neither of which the source has)
```suggestion
```
