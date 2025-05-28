From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typescript: 5.8.2 -> 5.8.3
Date: Wed, 28 May 2025 17:46:04 +0000
Message-ID: <411350.rc2112441644@nixpkgs.nixlore.dev>
In-Reply-To: <411350.patch.9efcbeb33797@nixpkgs.nixlore.dev>
References: <411350@nixpkgs.nixlore.dev> <411350.patch.9efcbeb33797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411350#discussion_r2112441644
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,72 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-fOA5IblxUd+C9ST3oI8IUmTTRL3exC63MPqW5hoWN0M=";
> +  # Prefer npmjs over the GitHub repository for source code.
> +  # The TypeScript project typically publishes stable, versioned code to npmjs,
> +  # whereas GitHub tags may sometimes include development versions.
> +  # For example:
> +  #   - https://github.com/microsoft/TypeScript/pull/61218#issuecomment-2911264050
> +  #   - https://github.com/microsoft/TypeScript/pull/60150#issuecomment-2648791588, 5.8.3 incldes this 5.9 breaking change

Sorry, this has typo 
```suggestion
  #   - https://github.com/microsoft/TypeScript/pull/60150#issuecomment-2648791588, 5.8.3 includes this 5.9 breaking change
```
